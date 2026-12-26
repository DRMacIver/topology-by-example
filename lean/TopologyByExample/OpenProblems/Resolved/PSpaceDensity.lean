/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces

/-!
# A nonseparable paracompact p-space with a separable Stone–Čech compactification

Let `K = ∏ n, Fin (n ^ 2 + 2)`, let `Q` be the countable set of points of `K` with finite support
and `M = K \ Q`. For a sequence `C` in `M` let `F C` be the closed set of all `z ∈ K` such that
`z n` is not one of the nonzero values among `C 0 n, …, C (n - 1) n`. No `C i` belongs to `F C`.
The compact space `Z` is the closure of the set of all `(q, x)`, where `q ∈ Q` and `x` is the
characteristic function of a set of sequences `C` with `q ∈ F C`. It is separable, the part `X` of
`Z` above `M` is dense and not separable, and `X` is mapped perfectly onto `M`.

If `X` is a dense subspace of a compact Hausdorff space `Z`, the canonical map from the Stone–Čech
compactification of `X` to `Z` is irreducible, so the density of the former is at most that of
`Z`. Hence `X` answers in the negative a question of E. van Douwen, recorded as Problem D13 of
M. E. Rudin's *Lectures on set theoretic topology* in E. Pearl's collection.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PSpaceDensity

/-! ### The Stone–Čech compactification of a dense subspace -/

/-- If a compact Hausdorff space with a dense subspace `X` is separable, so is the Stone–Čech
compactification of `X`. -/
theorem separableSpace_stoneCech {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
    [CompactSpace Z] [T2Space Z] [SeparableSpace Z] {i : X → Z} (hi : IsInducing i)
    (hd : DenseRange i) : SeparableSpace (StoneCech X) := by
  let g : StoneCech X → Z := stoneCechExtend hi.continuous
  have hg : Continuous g := continuous_stoneCechExtend hi.continuous
  have hgu (x : X) : g (stoneCechUnit x) = i x := stoneCechExtend_stoneCechUnit hi.continuous x
  have hfib {x : X} {y : StoneCech X} (hy : g y = i x) : y = stoneCechUnit x := by
    have : NeBot (comap stoneCechUnit (𝓝 y)) := by
      refine comap_neBot fun U hU ↦ ?_
      obtain ⟨_, hy, x, rfl⟩ := mem_closure_iff_nhds.1 (denseRange_stoneCechUnit y) U hU
      exact ⟨x, hy⟩
    have h1 : Tendsto stoneCechUnit (comap stoneCechUnit (𝓝 y)) (𝓝 y) := tendsto_comap
    have h2 : Tendsto i (comap stoneCechUnit (𝓝 y)) (𝓝 (i x)) := by
      rw [← hy]
      exact ((hg.tendsto y).comp h1).congr hgu
    have h3 : comap stoneCechUnit (𝓝 y) ≤ 𝓝 x := by
      rw [hi.nhds_eq_comap]
      exact tendsto_iff_comap.1 h2
    exact tendsto_nhds_unique h1 ((continuous_stoneCechUnit.tendsto x).mono_left h3)
  have hsurj : Function.Surjective g := by
    have hcl : IsClosed (range g) := (isCompact_range hg).isClosed
    have hsub : range i ⊆ range g := by
      rintro _ ⟨x, rfl⟩
      exact ⟨_, hgu x⟩
    exact range_eq_univ.1 (hcl.closure_eq ▸ (hd.mono hsub).closure_eq)
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense Z
  choose s hs using hsurj
  refine ⟨⟨s '' D, hDc.image s, ?_⟩⟩
  have himg : g '' closure (s '' D) = Set.univ := by
    apply eq_univ_of_univ_subset
    rw [← hD.closure_eq]
    refine closure_minimal ?_ (isClosed_closure.isCompact.image hg).isClosed
    intro d hd'
    exact ⟨s d, subset_closure (mem_image_of_mem s hd'), hs d⟩
  have hunit : range (stoneCechUnit : X → StoneCech X) ⊆ closure (s '' D) := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy, hyx⟩ : i x ∈ g '' closure (s '' D) := by rw [himg]; exact Set.mem_univ _
    exact hfib hyx ▸ hy
  exact dense_closure.1 (denseRange_stoneCechUnit.mono hunit)

/-! ### The compact space -/

/-- The compact metrizable product of the finite sets `Fin (n ^ 2 + 2)`. -/
abbrev K : Type := ∀ n : ℕ, Fin (n ^ 2 + 2)

/-- The points of `K` with infinite support. -/
def M : Set K := {z | {n | z n ≠ 0}.Infinite}

/-- The points whose nonzero `n`-th coordinate differs from those of `C 0, …, C (n - 1)`. -/
def F (C : ℕ → M) : Set K := {z | ∀ n, z n ≠ 0 → ∀ i < n, z n ≠ (C i).val n}

theorem isClosed_F (C : ℕ → M) : IsClosed (F C) := by
  have h : F C = ⋂ n, (fun z : K ↦ z n) ⁻¹' {a | a ≠ 0 → ∀ i < n, a ≠ (C i).val n} := by
    ext z
    simp [F]
  rw [h]
  exact isClosed_iInter fun n ↦ (isClosed_discrete _).preimage (continuous_apply n)

theorem notMem_F (C : ℕ → M) (i : ℕ) : (C i).val ∉ F C := by
  intro h
  obtain ⟨n, hn, hin⟩ := (C i).property.exists_gt i
  exact h n hn i hin rfl

/-- The points of finite support with characteristic functions of admissible sets. -/
def Y : Set (K × ((ℕ → M) → Bool)) := {p | p.1 ∉ M ∧ ∀ C, p.2 C = true → p.1 ∈ F C}

/-- The compact space. -/
abbrev Z : Type := closure Y

instance : CompactSpace Z := isCompact_iff_compactSpace.1 isClosed_closure.isCompact

/-- The projection of `Z` to `K`. -/
def φ (z : Z) : K := z.val.1

theorem continuous_φ : Continuous φ := continuous_fst.comp continuous_subtypeVal

theorem mem_F_of_mem_Z (z : Z) {C : ℕ → M} (h : z.val.2 C = true) : φ z ∈ F C := by
  have hcl : IsClosed {p : K × ((ℕ → M) → Bool) | p.2 C = true → p.1 ∈ F C} := by
    have h1 : IsOpen ((fun p : K × ((ℕ → M) → Bool) ↦ p.2 C) ⁻¹' {true}) :=
      (isOpen_discrete _).preimage (by fun_prop)
    exact isClosed_imp h1 ((isClosed_F C).preimage continuous_fst)
  exact closure_minimal (show Y ⊆ _ from fun p hp ↦ hp.2 C) hcl z.property h

theorem countable_compl_M : (Mᶜ : Set K).Countable := by
  have hsub : (Mᶜ : Set K) ⊆ ⋃ N : ℕ, {z | ∀ n ≥ N, z n = 0} := by
    intro z hz
    obtain ⟨N, hN⟩ := (not_infinite.1 hz).bddAbove
    refine mem_iUnion.2 ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra h
    exact absurd (hN h) (by omega)
  refine (countable_iUnion fun N ↦ ?_).mono hsub
  refine Set.countable_iff_exists_injOn.2 ?_
  obtain ⟨e, he⟩ := exists_injective_nat (Fin N → ℕ)
  refine ⟨fun z ↦ e fun n ↦ (z n : ℕ), fun z hz w hw h ↦ ?_⟩
  funext n
  by_cases hn : n < N
  · exact Fin.ext (congrFun (he h) ⟨n, hn⟩)
  · rw [hz n (not_lt.1 hn), hw n (not_lt.1 hn)]

theorem separableSpace_cube : SeparableSpace ((ℕ → M) → Bool) := by
  have : SeparableSpace (ℝ → Bool) := CantorCubeContinuum.separableSpace
  have hcard : #(ℕ → M) ≤ #ℝ := by
    rw [mk_real, mk_arrow, lift_id, lift_id, mk_nat]
    calc #M ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := by
          refine power_le_power_right ((mk_set_le M).trans ?_)
          rw [mk_pi]
          refine (prod_le_prod _ (fun _ ↦ ℵ₀) fun n ↦ (lt_aleph0_of_finite _).le).trans ?_
          simp
      _ = 𝔠 := continuum_power_aleph0
  obtain ⟨e⟩ := hcard
  have hs : Function.Surjective fun (x : ℝ → Bool) (C : ℕ → M) ↦ x (e C) :=
    e.injective.surjective_comp_right
  exact hs.denseRange.separableSpace (continuous_pi fun C ↦ continuous_apply _)

instance : SeparableSpace Z := by
  classical
  have := separableSpace_cube
  obtain ⟨E, hEc, hE⟩ := exists_countable_dense ((ℕ → M) → Bool)
  let f (q : K) (x : (ℕ → M) → Bool) : K × ((ℕ → M) → Bool) :=
    (q, fun C ↦ x C && decide (q ∈ F C))
  have hf (q : K) : Continuous (f q) := by
    refine continuous_const.prodMk (continuous_pi fun C ↦ ?_)
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ b && decide (q ∈ F C))).comp
      (continuous_apply C)
  let D : Set (K × ((ℕ → M) → Bool)) := ⋃ q ∈ (Mᶜ : Set K), f q '' E
  have hDc : D.Countable := countable_compl_M.biUnion fun q _ ↦ hEc.image _
  have hDY : D ⊆ Y := by
    intro p hp
    obtain ⟨q, hq, x, -, rfl⟩ := mem_iUnion₂.1 hp
    exact ⟨hq, fun C hC ↦ by simpa [f] using (Bool.and_eq_true_iff.1 hC).2⟩
  have hYD : Y ⊆ closure D := by
    rintro ⟨q, x⟩ ⟨hq, hx⟩
    have hqx : f q x = (q, x) := by
      refine Prod.ext rfl (funext fun C ↦ ?_)
      by_cases h : x C = true
      · simp [f, h, hx C h]
      · simp [f, h]
    rw [← hqx]
    refine closure_mono (subset_biUnion_of_mem (u := fun q ↦ f q '' E) hq) ?_
    exact image_closure_subset_closure_image (hf q) (mem_image_of_mem _ (hE x))
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun z ↦ ?_⟩⟩
  rw [closure_subtype, image_preimage_eq_inter_range, Subtype.range_val,
    inter_eq_left.2 (hDY.trans subset_closure)]
  exact closure_minimal hYD isClosed_closure z.property

/-! ### The dense part above `M` -/

/-- The part of `Z` above the points of infinite support. -/
abbrev X : Type := φ ⁻¹' M

/-- The point of `K` which agrees with `m` below `j` and is `0` from `j` on. -/
def cut (m : K) (j : ℕ) : K := fun n ↦ if n < j then m n else 0

theorem cut_notMem (m : K) (j : ℕ) : cut m j ∉ M := by
  refine not_infinite.2 ((finite_lt_nat j).subset fun n hn ↦ ?_)
  by_contra h
  exact hn (by simp only [cut, ite_eq_right_iff]; exact fun h' ↦ absurd h' h)

theorem tendsto_cut (m : K) : Tendsto (cut m) atTop (𝓝 m) := by
  refine tendsto_pi_nhds.2 fun n ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop n] with j hj
  simp [cut, hj]

theorem cut_mem_F {C : ℕ → M} {m : K} (hm : m ∈ F C) (j : ℕ) : cut m j ∈ F C := by
  intro n hn i hi
  by_cases h : n < j
  · simp only [cut, h, ite_true] at hn ⊢
    exact hm n hn i hi
  · simp [cut, h] at hn

/-- A point of the product whose characteristic function is admissible lies in `Z`. -/
theorem mem_closure_Y {m : K} {x : (ℕ → M) → Bool} (h : ∀ C, x C = true → m ∈ F C) :
    (m, x) ∈ closure Y :=
  mem_closure_of_tendsto ((tendsto_cut m).prodMk_nhds tendsto_const_nhds)
    (Eventually.of_forall fun j ↦ ⟨cut_notMem m j, fun C hC ↦ cut_mem_F (h C hC) j⟩)

/-- Finitely many of the sets `F C` containing a point `q` contain a point of `M` which agrees with
`q` on a given finite set of coordinates. -/
theorem exists_mem_M {q : K} (J : Finset (ℕ → M)) (hJ : ∀ C ∈ J, q ∈ F C) (N₀ : ℕ) :
    ∃ m ∈ M, (∀ n < N₀, m n = q n) ∧ ∀ C ∈ J, m ∈ F C := by
  classical
  let N := max N₀ J.card
  let S (n : ℕ) : Finset (Fin (n ^ 2 + 2)) :=
    insert 0 (J.biUnion fun C ↦ (Finset.range n).image fun i ↦ (C i).val n)
  have hS (n : ℕ) (hn : N ≤ n) : ∃ a, a ∉ S n := by
    have hcard : (S n).card < Fintype.card (Fin (n ^ 2 + 2)) := by
      have h1 : (J.biUnion fun C ↦ (Finset.range n).image fun i ↦ (C i).val n).card
          ≤ J.card * n := Finset.card_biUnion_le_card_mul _ _ _ fun C _ ↦
        Finset.card_image_le.trans (Finset.card_range n).le
      have h2 : J.card * n ≤ n * n := Nat.mul_le_mul_right n ((le_max_right _ _).trans hn)
      have h3 := Finset.card_insert_le (0 : Fin (n ^ 2 + 2))
        (J.biUnion fun C ↦ (Finset.range n).image fun i ↦ (C i).val n)
      have h4 : n ^ 2 = n * n := pow_two n
      have h5 : (S n).card ≤ n * n + 1 := h3.trans (Nat.succ_le_succ (h1.trans h2))
      rw [Fintype.card_fin]
      omega
    obtain ⟨a, -, ha⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (hcard.trans_eq Finset.card_univ.symm)
    exact ⟨a, ha⟩
  choose! a ha using hS
  have hpos (n : ℕ) (hn : N ≤ n) : a n ≠ 0 := fun h ↦ ha n hn (h ▸ Finset.mem_insert_self _ _)
  refine ⟨fun n ↦ if n < N then q n else a n, ?_, fun n hn ↦ ?_, fun C hC n hn i hi ↦ ?_⟩
  · refine (infinite_of_not_bddAbove (not_bddAbove_Ici N)).mono fun n hn ↦ ?_
    have : ¬ n < N := not_lt.2 hn
    change (if n < N then q n else a n) ≠ 0
    rw [ite_eq_right this]
    exact hpos n hn
  · exact ite_eq_left (hn.trans_le (le_max_left _ _))
  · by_cases h : n < N
    · simp only [h, ite_true] at hn ⊢
      exact hJ C hC n hn i hi
    · simp only [h, ite_false]
      intro h'
      apply ha n (not_lt.1 h)
      rw [h']
      exact Finset.mem_insert_of_mem (Finset.mem_biUnion.2
        ⟨C, hC, Finset.mem_image_of_mem _ (Finset.mem_range.2 hi)⟩)

/-- `X` is dense in `Z`. -/
theorem denseRange_val : DenseRange (Subtype.val : X → Z) := by
  classical
  have key : Y ⊆ closure (Subtype.val '' (φ ⁻¹' M)) := by
    rintro ⟨q, x⟩ ⟨-, hx⟩
    rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hW
    obtain ⟨N₀, hN₀⟩ : ∃ N₀ : ℕ, ∀ m : K, (∀ n < N₀, m n = q n) → m ∈ U := by
      rw [nhds_pi, Filter.mem_pi'] at hU
      obtain ⟨I, t, ht, htU⟩ := hU
      refine ⟨I.sup id + 1, fun m hm ↦ htU fun n hn ↦ ?_⟩
      rw [hm n (Nat.lt_succ_of_le (Finset.le_sup (f := id) hn))]
      exact mem_of_mem_nhds (ht n)
    obtain ⟨J, hJ⟩ : ∃ J : Finset (ℕ → M), ∀ y : (ℕ → M) → Bool, (∀ C ∈ J, y C = x C) →
        y ∈ V := by
      rw [nhds_pi, Filter.mem_pi'] at hV
      obtain ⟨I, t, ht, htV⟩ := hV
      refine ⟨I, fun y hy ↦ htV fun C hC ↦ ?_⟩
      rw [hy C hC]
      exact mem_of_mem_nhds (ht C)
    obtain ⟨m, hm, hmq, hmF⟩ := exists_mem_M (J.filter fun C ↦ x C = true)
      (fun C hC ↦ hx C (Finset.mem_filter.1 hC).2) N₀
    let y : (ℕ → M) → Bool := fun C ↦ decide (C ∈ J) && x C
    have hmem : (m, y) ∈ closure Y := mem_closure_Y fun C hC ↦ by
      have := Bool.and_eq_true_iff.1 hC
      exact hmF C (Finset.mem_filter.2 ⟨of_decide_eq_true this.1, this.2⟩)
    exact ⟨(m, y), hUV ⟨hN₀ m hmq, hJ y fun C hC ↦ by simp [y, hC]⟩, ⟨⟨_, hmem⟩, hm, rfl⟩⟩
  rw [DenseRange, Subtype.range_val]
  intro z
  rw [closure_subtype]
  exact closure_minimal key isClosed_closure z.property

/-- `X` is not separable. -/
theorem not_separableSpace_X : ¬ SeparableSpace X := by
  intro _
  let C₀ : ℕ → M := fun _ ↦ ⟨fun _ ↦ 1, by simp [M, infinite_univ]⟩
  have hO (C : ℕ → M) : IsOpen ((fun z : Z ↦ z.val.2 C) ⁻¹' {true}) :=
    (isOpen_discrete _).preimage (by fun_prop)
  have hne (C : ℕ → M) : ∃ x : X, x.val.val.2 C = true := by
    classical
    have h0 : ((0 : K), fun D ↦ decide (D = C)) ∈ closure Y :=
      mem_closure_Y fun D _ n hn ↦ absurd rfl hn
    obtain ⟨_, hx, x, rfl⟩ := denseRange_val.inter_open_nonempty _ (hO C) ⟨⟨_, h0⟩, by simp⟩
    exact ⟨x, hx⟩
  have : Nonempty X := ⟨(hne C₀).choose⟩
  let H : ℕ → X := denseSeq X
  let C : ℕ → M := fun i ↦ ⟨φ (H i).val, (H i).property⟩
  obtain ⟨_, hx, i, rfl⟩ := (denseRange_denseSeq X).inter_open_nonempty _
    ((hO C).preimage continuous_subtypeVal) (hne C)
  exact notMem_F C i (mem_F_of_mem_Z (H i).val hx)

/-- `X` is a paracompact p-space. -/
theorem isParacompactPSpace_X : PearlTopologyProceedings2.IsParacompactPSpace X := by
  refine ⟨inferInstance, M, inferInstance, M.restrictPreimage φ, inferInstance, ?_⟩
  have hp : IsProperMap (M.restrictPreimage φ) := continuous_φ.isProperMap.restrictPreimage M
  refine ⟨hp.continuous, hp.isClosedMap, fun m ↦ ?_, fun y ↦ hp.isCompact_preimage
    isCompact_singleton⟩
  have hm : (m.val, fun _ ↦ false) ∈ closure Y := mem_closure_Y fun C hC ↦ by simp at hC
  exact ⟨⟨⟨_, hm⟩, m.property⟩, rfl⟩

/-- A space of countable density is separable. -/
theorem separableSpace_of_topDensity_le {W : Type} [TopologicalSpace W]
    (h : topDensity W ≤ ℵ₀) : SeparableSpace W := by
  obtain ⟨D, hD, hc⟩ := csInf_mem (s := {κ | ∃ D : Set W, Dense D ∧ #D = κ})
    ⟨_, Set.univ, dense_univ, rfl⟩
  refine ⟨⟨D, ?_, hD⟩⟩
  rw [← le_aleph0_iff_set_countable, hc]
  exact h

/-- There is a paracompact p-space whose density differs from that of its Stone–Čech
compactification. -/
theorem op4249 :
    ¬ PearlTopologyProceedings2.RudinD13ParacompactPSpaceDensityStoneCech := by
  intro h
  have h1 := h X isParacompactPSpace_X
  have : SeparableSpace (StoneCech X) :=
    separableSpace_stoneCech IsInducing.subtypeVal denseRange_val
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense (StoneCech X)
  refine not_separableSpace_X (separableSpace_of_topDensity_le (h1 ▸ ?_))
  have h2 : topDensity (StoneCech X) ≤ #D := csInf_le' ⟨D, hD, rfl⟩
  exact h2.trans (le_aleph0_iff_set_countable.2 hDc)

end TopologyByExample.OpenProblems.Resolved.PSpaceDensity

end
