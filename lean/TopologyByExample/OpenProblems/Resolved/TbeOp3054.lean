/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
# A compactification which is not the Fell compactification of a core-compact sober topology

The answer to `LawsonMisloveCoreCompactSoberPatchMetric` is negative. In a countable core-compact
sober space the compact open sets form a base: enumerating the points, one builds an increasing
sequence of open sets `Aₙ` and a decreasing sequence of open sets `Bₙ`, with `Aₙ` way below `Bₙ`
and `Bₙ₊₁` way below `Bₙ`, which decide every point, so that `⋃ Aₙ = ⋂ Bₙ`; a minimal closed set
argument and sobriety show that this open set is compact. Hence the Fell hyperspace of such a space
is totally separated.

Now let `X` be the closure in the plane of the grid of points `(k / (n+1), 1 / (n+1))`, `k ≤ n+1`,
and let `U` be the set of grid points. Then `U` is countable, open and dense in the compact metric
space `X`, and `X` contains a segment. So `X` does not embed in the Fell hyperspace of any
core-compact sober topology on `U`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3054

section CompactOpen

variable {Y : Type} [TopologicalSpace Y]

/-- `A` is way below `B`: every open cover of `B` finitely covers `A`. -/
private def WayBelow (A B : Set Y) : Prop :=
  ∀ 𝒰 : Set (Set Y), (∀ W ∈ 𝒰, IsOpen W) → B ⊆ ⋃₀ 𝒰 →
    ∃ ℱ : Finset (Set Y), (↑ℱ : Set (Set Y)) ⊆ 𝒰 ∧ A ⊆ ⋃ W ∈ ℱ, W

private theorem WayBelow.subset {A B : Set Y} (h : WayBelow A B) (hB : IsOpen B) : A ⊆ B := by
  obtain ⟨ℱ, hℱ, hA⟩ := h {B} (fun W hW ↦ (mem_singleton_iff.1 hW) ▸ hB) (by simp)
  refine hA.trans (iUnion₂_subset fun W hW ↦ ?_)
  exact (mem_singleton_iff.1 (hℱ hW)).subset

private theorem interpolate (hY : IsCoreCompact Y) {A B : Set Y} (hB : IsOpen B)
    (hAB : WayBelow A B) : ∃ C, IsOpen C ∧ WayBelow A C ∧ WayBelow C B := by
  classical
  set 𝒲 : Set (Set Y) := {D | IsOpen D ∧ ∃ E, IsOpen E ∧ WayBelow D E ∧ WayBelow E B} with h𝒲
  have hcov : B ⊆ ⋃₀ 𝒲 := by
    intro y hy
    obtain ⟨E, hE, hyE, -, hEB⟩ := hY y B hB hy
    obtain ⟨D, hD, hyD, -, hDE⟩ := hY y E hE hyE
    exact ⟨D, ⟨hD, E, hE, hDE, hEB⟩, hyD⟩
  obtain ⟨ℱ, hℱ, hA⟩ := hAB 𝒲 (fun W hW ↦ hW.1) hcov
  have hch : ∀ D ∈ ℱ, ∃ E, IsOpen E ∧ WayBelow D E ∧ WayBelow E B := fun D hD ↦ (hℱ hD).2
  choose! E hEo hDE hEB using hch
  refine ⟨⋃ D ∈ ℱ, E D, isOpen_biUnion fun D hD ↦ hEo D hD, ?_, ?_⟩
  · intro 𝒰 h𝒰 hC
    have h : ∀ D ∈ ℱ, ∃ 𝒢 : Finset (Set Y), (↑𝒢 : Set (Set Y)) ⊆ 𝒰 ∧ D ⊆ ⋃ W ∈ 𝒢, W :=
      fun D hD ↦ hDE D hD 𝒰 h𝒰 ((subset_biUnion_of_mem (u := E) hD).trans hC)
    choose! 𝒢 h𝒢 hD𝒢 using h
    refine ⟨ℱ.biUnion 𝒢, ?_, hA.trans (iUnion₂_subset fun D hD ↦ (hD𝒢 D hD).trans ?_)⟩
    · intro W hW
      obtain ⟨D, hD, hWD⟩ := Finset.mem_biUnion.1 hW
      exact h𝒢 D hD hWD
    · exact iUnion₂_subset fun W hW ↦
        subset_biUnion_of_mem (u := id) (Finset.mem_biUnion.2 ⟨D, hD, hW⟩)
  · intro 𝒰 h𝒰 hBc
    have h : ∀ D ∈ ℱ, ∃ 𝒢 : Finset (Set Y), (↑𝒢 : Set (Set Y)) ⊆ 𝒰 ∧ E D ⊆ ⋃ W ∈ 𝒢, W :=
      fun D hD ↦ hEB D hD 𝒰 h𝒰 hBc
    choose! 𝒢 h𝒢 hE𝒢 using h
    refine ⟨ℱ.biUnion 𝒢, ?_, iUnion₂_subset fun D hD ↦ (hE𝒢 D hD).trans ?_⟩
    · intro W hW
      obtain ⟨D, hD, hWD⟩ := Finset.mem_biUnion.1 hW
      exact h𝒢 D hD hWD
    · exact iUnion₂_subset fun W hW ↦
        subset_biUnion_of_mem (u := id) (Finset.mem_biUnion.2 ⟨D, hD, hW⟩)

/-- A way-below pair of open sets. -/
private structure Pair (Y : Type) [TopologicalSpace Y] where
  A : Set Y
  B : Set Y
  isOpen_A : IsOpen A
  isOpen_B : IsOpen B
  wayBelow : WayBelow A B

private theorem Pair.subset (p : Pair Y) : p.A ⊆ p.B :=
  p.wayBelow.subset p.isOpen_B

private theorem Pair.exists_next (hY : IsCoreCompact Y) (p : Pair Y) (y : Y) :
    ∃ q : Pair Y, p.A ⊆ q.A ∧ WayBelow q.B p.B ∧ (y ∈ q.A ∨ y ∉ q.B) := by
  obtain ⟨C, hC, hAC, hCB⟩ := interpolate hY p.isOpen_B p.wayBelow
  obtain ⟨D, hD, hCD, hDB⟩ := interpolate hY p.isOpen_B hCB
  obtain ⟨E, hE, hDE, hEB⟩ := interpolate hY p.isOpen_B hDB
  by_cases hy : y ∈ D
  · exact ⟨⟨D, E, hD, hE, hDE⟩, (hAC.subset hC).trans (hCD.subset hD), hEB, Or.inl hy⟩
  · exact ⟨⟨C, D, hC, hD, hCD⟩, hAC.subset hC, hDB, Or.inr hy⟩

private theorem exists_compact_open [Countable Y] (hY : IsCoreCompact Y) (hS : IsSoberSpace Y)
    {x : Y} {V : Set Y} (hV : IsOpen V) (hx : x ∈ V) :
    ∃ K : Set Y, IsOpen K ∧ IsCompact K ∧ x ∈ K ∧ K ⊆ V := by
  have : Nonempty Y := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Y
  obtain ⟨A₀, hA₀, hxA₀, -, hA₀V⟩ := hY x V hV hx
  choose next hnextA hnextB hdec using Pair.exists_next hY
  let s : ℕ → Pair Y := fun n ↦
    Nat.rec ⟨A₀, V, hA₀, hV, hA₀V⟩ (fun m p ↦ next p (e m)) n
  have hsA : Monotone fun n ↦ (s n).A := monotone_nat_of_le_succ fun n ↦ hnextA (s n) (e n)
  have hwb : ∀ n, WayBelow (s (n + 1)).B (s n).B := fun n ↦ hnextB (s n) (e n)
  have hsB : Antitone fun n ↦ (s n).B :=
    antitone_nat_of_succ_le fun n ↦ (hwb n).subset (s n).isOpen_B
  set K := ⋃ n, (s n).A with hK
  have hKB : ∀ n, K ⊆ (s n).B := by
    intro n
    refine iUnion_subset fun m ↦ ?_
    exact ((hsA (le_max_left m n)).trans (s (max m n)).subset).trans (hsB (le_max_right m n))
  have hBK : ∀ y, (∀ n, y ∈ (s n).B) → y ∈ K := by
    intro y hy
    obtain ⟨n, rfl⟩ := he y
    rcases hdec (s n) (e n) with h | h
    · exact mem_iUnion.2 ⟨n + 1, h⟩
    · exact absurd (hy (n + 1)) h
  have hKo : IsOpen K := isOpen_iUnion fun n ↦ (s n).isOpen_A
  have hxK : x ∈ K := mem_iUnion.2 ⟨0, hxA₀⟩
  have hmain : ∀ O : Set Y, IsOpen O → K ⊆ O → ∃ n, (s n).B ⊆ O := by
    intro O hO hKO
    by_contra hcon
    push Not at hcon
    set 𝒞 : Set (Set Y) := {F | IsClosed F ∧ F ⊆ Oᶜ ∧ ∀ n, (F ∩ (s n).B).Nonempty} with h𝒞
    have hOc : Oᶜ ∈ 𝒞 := by
      refine ⟨hO.isClosed_compl, subset_rfl, fun n ↦ ?_⟩
      obtain ⟨y, hy, hyO⟩ := not_subset.1 (hcon n)
      exact ⟨y, hyO, hy⟩
    have hchain : ∀ c ⊆ 𝒞, IsChain (· ⊆ ·) c → c.Nonempty → ∃ lb ∈ 𝒞, ∀ F ∈ c, lb ⊆ F := by
      intro c hc hch hne
      refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hc hF).1, ?_, fun n ↦ ?_⟩,
        fun F hF ↦ sInter_subset_of_mem hF⟩
      · obtain ⟨F, hF⟩ := hne
        exact (sInter_subset_of_mem hF).trans (hc hF).2.1
      by_contra hemp
      have hcov : (s n).B ⊆ ⋃₀ (compl '' c) := by
        intro y hy
        have : y ∉ ⋂₀ c := fun h ↦ hemp ⟨y, h, hy⟩
        rw [mem_sInter] at this
        push Not at this
        obtain ⟨F, hF, hyF⟩ := this
        exact ⟨Fᶜ, mem_image_of_mem _ hF, hyF⟩
      obtain ⟨ℱ, hℱ, hsub⟩ := hwb n (compl '' c)
        (by rintro W ⟨F, hF, rfl⟩; exact (hc hF).1.isOpen_compl) hcov
      have hlow : ∀ 𝒢 : Finset (Set Y), (↑𝒢 : Set (Set Y)) ⊆ compl '' c →
          ∃ F ∈ c, ∀ W ∈ 𝒢, W ⊆ Fᶜ := by
        classical
        intro 𝒢
        induction 𝒢 using Finset.induction_on with
        | empty =>
          intro _
          obtain ⟨F, hF⟩ := hne
          exact ⟨F, hF, by simp⟩
        | insert W 𝒢 _ ih =>
          intro h
          rw [Finset.coe_insert, insert_subset_iff] at h
          obtain ⟨F, hF, hF𝒢⟩ := ih h.2
          obtain ⟨G, hG, rfl⟩ := h.1
          rcases hch.total hF hG with hle | hle
          · refine ⟨F, hF, fun W hW ↦ ?_⟩
            rcases Finset.mem_insert.1 hW with rfl | hW
            · exact compl_subset_compl.2 hle
            · exact hF𝒢 W hW
          · refine ⟨G, hG, fun W hW ↦ ?_⟩
            rcases Finset.mem_insert.1 hW with rfl | hW
            · exact subset_rfl
            · exact (hF𝒢 W hW).trans (compl_subset_compl.2 hle)
      obtain ⟨F, hF, hFℱ⟩ := hlow ℱ hℱ
      obtain ⟨y, hyF, hyB⟩ := (hc hF).2.2 (n + 1)
      obtain ⟨W, hW, hyW⟩ := mem_iUnion₂.1 (hsub hyB)
      exact hFℱ W hW hyW hyF
    obtain ⟨F, -, hmin⟩ := zorn_superset_nonempty 𝒞 hchain _ hOc
    obtain ⟨hFc, hFO, hFB⟩ := hmin.prop
    have hsmall : ∀ u : Set Y, IsOpen u → (F ∩ u).Nonempty →
        ∃ n, F ∩ (s n).B ⊆ u := by
      intro u hu hne
      by_contra h
      push Not at h
      have hmem : F \ u ∈ 𝒞 := by
        refine ⟨hFc.sdiff hu, sdiff_subset.trans hFO, fun n ↦ ?_⟩
        obtain ⟨y, hy, hyu⟩ := not_subset.1 (h n)
        exact ⟨y, ⟨hy.1, hyu⟩, hy.2⟩
      obtain ⟨y, hyF, hyu⟩ := hne
      exact (hmin.le_of_le hmem sdiff_subset hyF).2 hyu
    have hirr : IsIrreducible F := by
      refine ⟨(hFB 0).left, fun u v hu hv hFu hFv ↦ ?_⟩
      obtain ⟨n, hn⟩ := hsmall u hu hFu
      obtain ⟨m, hm⟩ := hsmall v hv hFv
      obtain ⟨y, hyF, hyB⟩ := hFB (max n m)
      exact ⟨y, hyF, hn ⟨hyF, hsB (le_max_left n m) hyB⟩, hm ⟨hyF, hsB (le_max_right n m) hyB⟩⟩
    obtain ⟨z, hz, -⟩ := hS F hFc hirr
    have hzF : z ∈ F := hz ▸ subset_closure (mem_singleton z)
    have hzK : z ∈ K := by
      refine hBK z fun n ↦ ?_
      obtain ⟨y, hyF, hyB⟩ := hFB n
      rw [← hz] at hyF
      obtain ⟨w, hwB, hw⟩ := mem_closure_iff.1 hyF _ (s n).isOpen_B hyB
      exact (mem_singleton_iff.1 hw) ▸ hwB
    exact hFO hzF (hKO hzK)
  refine ⟨K, hKo, ?_, hxK, hKB 0⟩
  refine isCompact_of_finite_subcover fun {ι} U hUo hKU ↦ ?_
  classical
  obtain ⟨n, hn⟩ := hmain (⋃ i, U i) (isOpen_iUnion hUo) hKU
  obtain ⟨ℱ, hℱ, hsub⟩ := hwb n (range U) (by rintro W ⟨i, rfl⟩; exact hUo i)
    (by rwa [sUnion_range])
  rw [← image_univ] at hℱ
  obtain ⟨t, -, rfl⟩ := Finset.subset_set_image_iff.1 hℱ
  refine ⟨t, (hKB (n + 1)).trans (hsub.trans ?_)⟩
  rw [Finset.set_biUnion_finset_image]

/-- The Fell hyperspace of a countable core-compact sober space is totally separated. -/
private theorem exists_isClopen_fell [Countable Y] (hY : IsCoreCompact Y) (hS : IsSoberSpace Y)
    {F G : {F : Set Y // IsClosed F}} {x : Y} (hxF : x ∈ F.val) (hxG : x ∉ G.val) :
    ∃ S : Set {F : Set Y // IsClosed F},
      @IsClopen _ (fellTopology ‹TopologicalSpace Y›) S ∧ F ∈ S ∧ G ∉ S := by
  obtain ⟨K, hKo, hKc, hxK, hKG⟩ := exists_compact_open hY hS G.property.isOpen_compl hxG
  have hKs : IsSaturatedSet K :=
    (subset_sInter fun U (h : IsOpen U ∧ K ⊆ U) ↦ h.2).antisymm
      (sInter_subset_of_mem ⟨hKo, subset_rfl⟩)
  let _ : TopologicalSpace {F : Set Y // IsClosed F} := fellTopology ‹TopologicalSpace Y›
  refine ⟨{H | (H.val ∩ K).Nonempty}, ⟨?_, ?_⟩, ⟨x, hxF, hxK⟩, ?_⟩
  · rw [← isOpen_compl_iff]
    refine isOpen_generateFrom_of_mem (Or.inr ⟨K, hKc, hKs, ?_⟩)
    ext H
    simp [disjoint_iff_inter_eq_empty, not_nonempty_iff_eq_empty]
  · exact isOpen_generateFrom_of_mem (Or.inl ⟨K, hKo, rfl⟩)
  · rintro ⟨y, hyG, hyK⟩
    exact hKG hyK hyG

private theorem exists_isClopen_fell_of_ne [Countable Y] (hY : IsCoreCompact Y)
    (hS : IsSoberSpace Y) {F G : {F : Set Y // IsClosed F}} (h : F ≠ G) :
    ∃ S : Set {F : Set Y // IsClosed F},
      @IsClopen _ (fellTopology ‹TopologicalSpace Y›) S ∧ F ∈ S ∧ G ∉ S := by
  by_cases hFG : F.val ⊆ G.val
  · have hGF : ¬ G.val ⊆ F.val := fun h' ↦ h (Subtype.ext (hFG.antisymm h'))
    obtain ⟨x, hxG, hxF⟩ := not_subset.1 hGF
    obtain ⟨S, hS', hGS, hFS⟩ := exists_isClopen_fell hY hS (F := G) (G := F) hxG hxF
    let _ : TopologicalSpace {F : Set Y // IsClosed F} := fellTopology ‹TopologicalSpace Y›
    exact ⟨Sᶜ, hS'.compl, hFS, fun h' ↦ h' hGS⟩
  · obtain ⟨x, hxF, hxG⟩ := not_subset.1 hFG
    exact exists_isClopen_fell hY hS hxF hxG

end CompactOpen

/-- The grid point `(k / (n+1), 1 / (n+1))`, with `k` truncated at `n + 1`. -/
private noncomputable def gridPoint (q : ℕ × ℕ) : ℝ × ℝ :=
  ((min q.2 (q.1 + 1) : ℕ) / (q.1 + 1 : ℝ), 1 / (q.1 + 1 : ℝ))

private theorem range_gridPoint_subset : range gridPoint ⊆ Icc 0 1 ×ˢ Icc 0 1 := by
  rintro _ ⟨⟨n, k⟩, rfl⟩
  have hn : (0 : ℝ) < n + 1 := by positivity
  refine ⟨⟨by simp only [gridPoint]; positivity, ?_⟩, ⟨by simp only [gridPoint]; positivity, ?_⟩⟩
  · simp only [gridPoint]
    rw [div_le_one hn]
    exact_mod_cast min_le_right k (n + 1)
  · simp only [gridPoint]
    rw [div_le_one hn]
    linarith [Nat.cast_nonneg (α := ℝ) n]

private theorem mem_range_of_pos {z : ℝ × ℝ} (hz : z ∈ closure (range gridPoint))
    (hpos : 0 < z.2) : z ∈ range gridPoint := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hpos)
  set S : Set (ℝ × ℝ) := gridPoint '' (Iic N ×ˢ Iic (N + 1)) with hSdef
  have hS : S.Finite := ((finite_Iic N).prod (finite_Iic (N + 1))).image _
  have hsub : {w : ℝ × ℝ | z.2 / 2 < w.2} ∩ range gridPoint ⊆ S := by
    rintro _ ⟨hw, ⟨⟨n, k⟩, rfl⟩⟩
    have hnN : n ≤ N := by
      by_contra h
      have h' : (N : ℝ) + 1 ≤ n + 1 := by exact_mod_cast (by lia : N + 1 ≤ n + 1)
      have : 1 / ((n : ℝ) + 1) ≤ 1 / (N + 1) := one_div_le_one_div_of_le (by positivity) h'
      simp only [gridPoint, mem_ofPred_eq] at hw
      linarith
    refine ⟨(n, min k (n + 1)), ⟨hnN, ?_⟩, ?_⟩
    · exact (min_le_right k (n + 1)).trans (Nat.succ_le_succ hnN)
    · simp [gridPoint]
  have hz' : z ∈ closure ({w : ℝ × ℝ | z.2 / 2 < w.2} ∩ range gridPoint) :=
    (isOpen_lt continuous_const continuous_snd).inter_closure ⟨half_lt_self hpos, hz⟩
  have := closure_minimal hsub hS.isClosed hz'
  exact image_subset_range _ _ this

private theorem segment_mem {a : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) :
    (a, (0 : ℝ)) ∈ closure (range gridPoint) := by
  have hn : Tendsto (fun n : ℕ ↦ (n : ℝ) + 1) atTop atTop :=
    tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop
  have h1 : Tendsto (fun n : ℕ ↦ (⌊a * ((n : ℝ) + 1)⌋₊ : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 a) :=
    (tendsto_nat_floor_mul_div_atTop ha.1).comp hn
  have h2 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  refine mem_closure_of_tendsto (f := fun n ↦ gridPoint (n, ⌊a * ((n : ℝ) + 1)⌋₊))
    ((h1.prodMk_nhds h2).congr fun n ↦ ?_) (Eventually.of_forall fun n ↦ mem_range_self _)
  have : ⌊a * ((n : ℝ) + 1)⌋₊ ≤ n + 1 := by
    refine Nat.floor_le_of_le ?_
    push_cast
    exact mul_le_of_le_one_left (by positivity) ha.2
  simp [gridPoint, min_eq_left this]

/-- **TBE-OP-3054**: there is a compact metrizable space with a dense open subset which carries no
core-compact sober topology with that space as its Fell compactification. -/
theorem disproved : ¬ LawsonMisloveCoreCompactSoberPatchMetric := by
  intro h
  let X : Set (ℝ × ℝ) := closure (range gridPoint)
  have hX : IsCompact X :=
    (isCompact_Icc.prod isCompact_Icc).closure_of_subset range_gridPoint_subset
  have : CompactSpace X := isCompact_iff_compactSpace.1 hX
  let U : Set X := {x | 0 < x.val.2}
  have hUo : IsOpen U :=
    isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)
  have hUd : Dense U := by
    rw [Subtype.dense_iff]
    refine closure_mono ?_
    rintro _ ⟨q, rfl⟩
    refine ⟨⟨gridPoint q, subset_closure (mem_range_self q)⟩, ?_, rfl⟩
    change (0 : ℝ) < 1 / (q.1 + 1 : ℝ)
    positivity
  have hUc : U.Countable := by
    refine ((countable_range gridPoint).preimage Subtype.val_injective).mono ?_
    intro x hx
    exact mem_range_of_pos x.property hx
  have : Countable U := hUc.to_subtype
  obtain ⟨t, hcc, hsob, -, hφ⟩ := h X inferInstance inferInstance U hUo hUd
  obtain ⟨φ, -⟩ := hφ
  let seg : unitInterval → X := fun a ↦ ⟨((a : ℝ), 0), segment_mem a.property⟩
  have hseg : Continuous seg :=
    (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  let _ : TopologicalSpace U := t
  let _ : TopologicalSpace {F : Set U // IsClosed F} := fellTopology t
  let f : unitInterval → {F : Set U // IsClosed F} := fun a ↦ (φ (seg a)).val
  have hf : Continuous f := continuous_subtypeVal.comp (φ.continuous.comp hseg)
  have hne : f 0 ≠ f 1 := by
    intro h01
    have h' : seg 0 = seg 1 := φ.injective (Subtype.ext h01)
    have := congrArg (fun x : X ↦ x.val.1) h'
    simp [seg] at this
  obtain ⟨S, hS, h0, h1⟩ := exists_isClopen_fell_of_ne hcc hsob hne
  rcases isClopen_iff.1 (hS.preimage hf) with hemp | huniv
  · exact (hemp.subset (show (0 : unitInterval) ∈ f ⁻¹' S from h0)).elim
  · exact h1 (show (1 : unitInterval) ∈ f ⁻¹' S from huniv ▸ mem_univ _)

end TopologyByExample.OpenProblems.Resolved.TbeOp3054
