/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OKNotT
public import TopologyByExample.OpenProblems.Resolved.HigsonCorona
public import TopologyByExample.OpenProblems.Resolved.BlockCoarse

/-!
# A weak P-point whose image in a metrizable Higson corona is not a weak P-point

The blocks of `BlockSystem` define a metrizable finitary coarse structure on `ℕ`
(`BlockCoarse`). Free ultrafilters which concentrate on blocks in the same way are not
separated by slowly oscillating functions. Choose infinitely many disjoint sets of blocks and an
ultrafilter `v n` of blocks on the `n`-th one, such that every finite pattern of the linked matrix
is realized in `v n`-almost all blocks. Kunen's construction gives a weak P-point `p` above a limit
of the corresponding filters. The image of `p` in the Higson corona is in the closure of the
countable set of images of the `v n`, but not in that set.

This answers in the negative a question of I. Protasov, recorded by T. Banakh and I. Protasov in
*Set-theoretical problems in asymptology* (Q&A in General Topology 40).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.HigsonImage

open LinkedMatrix LinkedFilters BlockSystem TopologyByExample.OpenProblems

/-! ### Ultrafilters of blocks -/

/-- The blocks whose level belongs to the `n`-th part of a partition of `ℕ`. -/
def part (n : ℕ) : Set Block := {i | (Nat.unpair i.1).1 = n}

/-- The blocks in which a pattern is realized. -/
def met (σ : Pattern Index) : Set Block := {i | ∃ p, blk p = i ∧ p ∈ σ.realization ent}

/-- The blocks of size `m` in the `n`-th part which realize all patterns of a finite set and lie
outside `W`. -/
def rest (n : ℕ) (T : Finset (Pattern Index)) (m : ℕ) (W : Set Block) : Set Block :=
  {i | i ∈ part n ∧ (∀ σ ∈ T, i ∈ met σ) ∧ size i = m ∧ i ∉ W}

/-- The filter of sets of blocks which contain, for some finite set of patterns and all large `m`,
almost all blocks of size `m` in the `n`-th part realizing these patterns. -/
def blockFilter (n : ℕ) : Filter Block where
  sets := {W | ∃ T : Finset (Pattern Index), ∃ M, ∀ m ≥ M, (rest n T m W).Finite}
  univ_sets := ⟨∅, 0, fun m _ ↦ finite_empty.subset fun i hi ↦ hi.2.2.2 (mem_univ i)⟩
  sets_of_superset := by
    rintro W W' ⟨S, M, h⟩ hW
    exact ⟨S, M, fun m hm ↦ (h m hm).subset fun i hi ↦
      ⟨hi.1, hi.2.1, hi.2.2.1, fun h' ↦ hi.2.2.2 (hW h')⟩⟩
  inter_sets := by
    classical
    rintro W W' ⟨S, M, h⟩ ⟨S', M', h'⟩
    refine ⟨S ∪ S', max M M', fun m hm ↦ ((h m ((le_max_left _ _).trans hm)).union
      (h' m ((le_max_right _ _).trans hm))).subset fun i hi ↦ ?_⟩
    by_cases hW : i ∈ W
    · exact Or.inr ⟨hi.1, fun σ hσ ↦ hi.2.1 σ (Finset.mem_union_right _ hσ), hi.2.2.1,
        fun h' ↦ hi.2.2.2 ⟨hW, h'⟩⟩
    · exact Or.inl ⟨hi.1, fun σ hσ ↦ hi.2.1 σ (Finset.mem_union_left _ hσ), hi.2.2.1, hW⟩

theorem mem_blockFilter {n : ℕ} {W : Set Block} : W ∈ blockFilter n ↔
    ∃ T : Finset (Pattern Index), ∃ M, ∀ m ≥ M, (rest n T m W).Finite := Iff.rfl

instance neBot_blockFilter (n : ℕ) : NeBot (blockFilter n) := by
  rw [neBot_iff, Ne, ← empty_mem_iff_bot, mem_blockFilter]
  rintro ⟨S, M, h⟩
  let L : List (Pattern Index) := S.toList ++ List.replicate M Pattern.empty
  have hL : M ≤ L.length := by simp [L]
  obtain ⟨K, hK⟩ := exists_rich_block L.length L.get
  obtain ⟨B, hB⟩ := ((h L.length hL).image Sigma.fst).bddAbove
  obtain ⟨i, hi, hir, g, -, hgi⟩ := hK (Nat.pair n (max K (B + 1)))
    ((le_max_left _ _).trans (Nat.right_le_pair _ _))
  have hmem : i ∈ rest n S L.length ∅ := by
    refine ⟨?_, fun σ hσ ↦ ?_, hir, notMem_empty i⟩
    · change (Nat.unpair i.1).1 = n
      rw [hi, Nat.unpair_pair]
    · obtain ⟨j, hj⟩ := List.mem_iff_get.1 (show σ ∈ L by simp [L, hσ])
      exact ⟨g j, (hgi j).1, hj ▸ (hgi j).2⟩
  have h1 := hB ⟨i, hmem, rfl⟩
  have h2 := (le_max_right K (B + 1)).trans (Nat.right_le_pair n _)
  rw [← hi] at h2
  exact absurd (h2.trans h1) (by simp)

/-- An ultrafilter of blocks above the `n`-th block filter. -/
noncomputable def ult (n : ℕ) : Ultrafilter Block := Ultrafilter.of (blockFilter n)

theorem mem_ult {n : ℕ} {W : Set Block} (h : W ∈ blockFilter n) : W ∈ ult n :=
  Ultrafilter.of_le (blockFilter n) h

theorem part_mem (n : ℕ) : part n ∈ ult n :=
  mem_ult (mem_blockFilter.2 ⟨∅, 0, fun _ _ ↦ finite_empty.subset fun _ hi ↦ hi.2.2.2 hi.1⟩)

theorem met_mem (n : ℕ) (σ : Pattern Index) : met σ ∈ ult n :=
  mem_ult (mem_blockFilter.2 ⟨{σ}, 0, fun _ _ ↦ finite_empty.subset fun _ hi ↦
    hi.2.2.2 (hi.2.1 σ (Finset.mem_singleton_self σ))⟩)

/-- The members of the ultrafilters contain infinitely many blocks of some size. -/
theorem exists_infinite {n : ℕ} {W : Set Block} (h : W ∈ ult n) :
    ∃ m, {i ∈ W | size i = m}.Infinite := by
  by_contra! hW
  refine Ultrafilter.compl_notMem_iff.2 h 
    (mem_ult (mem_blockFilter.2 ⟨∅, 0, fun m _ ↦ (hW m).subset ?_⟩))
  exact fun i hi ↦ ⟨not_not.1 hi.2.2.2, hi.2.2.1⟩

/-! ### The filters of points -/

/-- The blocks of `V` of size `m` which are not contained in `F`. -/
def cut (V : Set Block) (m : ℕ) (F : Set ℕ) : Set Block :=
  {i ∈ V | size i = m ∧ ∃ p, blk p = i ∧ p ∉ F}

/-- The filter of the sets which, for some `V ∈ v` and all `m`, contain almost all blocks of size
`m` in `V`. -/
def pointFilter (v : Ultrafilter Block) : Filter ℕ where
  sets := {F | ∃ V ∈ v, ∀ m, (cut V m F).Finite}
  univ_sets := ⟨univ, univ_mem, fun _ ↦ finite_empty.subset fun _ ⟨_, _, p, _, hp⟩ ↦
    hp (mem_univ p)⟩
  sets_of_superset := by
    rintro F F' ⟨V, hV, h⟩ hF
    exact ⟨V, hV, fun m ↦ (h m).subset fun i ⟨hi, hm, p, hp, hpF⟩ ↦
      ⟨hi, hm, p, hp, fun h' ↦ hpF (hF h')⟩⟩
  inter_sets := by
    rintro F F' ⟨V, hV, h⟩ ⟨V', hV', h'⟩
    refine ⟨V ∩ V', inter_mem hV hV', fun m ↦ ((h m).union (h' m)).subset ?_⟩
    rintro i ⟨hi, hm, p, hp, hpF⟩
    by_cases hF : p ∈ F
    · exact Or.inr ⟨hi.2, hm, p, hp, fun h ↦ hpF ⟨hF, h⟩⟩
    · exact Or.inl ⟨hi.1, hm, p, hp, hF⟩

theorem mem_pointFilter {v : Ultrafilter Block} {F : Set ℕ} :
    F ∈ pointFilter v ↔ ∃ V ∈ v, ∀ m, (cut V m F).Finite := Iff.rfl

theorem pointFilter_le_cofinite (v : Ultrafilter Block) : pointFilter v ≤ cofinite := by
  intro F hF
  refine ⟨univ, univ_mem, fun m ↦ ((mem_cofinite.1 hF).image blk).subset ?_⟩
  rintro i ⟨-, -, p, hp, hpF⟩
  exact ⟨p, hpF, hp⟩

/-- The points of the blocks of a member of `v` form a member of the filter of points. -/
theorem preimage_mem {v : Ultrafilter Block} {V : Set Block} (hV : V ∈ v) :
    blk ⁻¹' V ∈ pointFilter v :=
  ⟨V, hV, fun _ ↦ finite_empty.subset fun _ ⟨hi, _, _, hp, hpV⟩ ↦
    hpV (show blk _ ∈ V from hp ▸ hi)⟩

/-- Every pattern is realized in every member of the filters of points. -/
theorem inter_realization_nonempty {n : ℕ} {F : Set ℕ} (hF : F ∈ pointFilter (ult n))
    (σ : Pattern Index) : (F ∩ σ.realization ent).Nonempty := by
  obtain ⟨V, hV, h⟩ := hF
  obtain ⟨m, hm⟩ := exists_infinite (inter_mem hV (met_mem n σ))
  obtain ⟨i, ⟨⟨hiV, p, hp, hpσ⟩, him⟩, hi⟩ := (hm.sdiff (h m)).nonempty
  refine ⟨p, ?_, hpσ⟩
  by_contra hpF
  exact hi ⟨hiV, him, p, hp, hpF⟩

instance neBot_pointFilter (n : ℕ) : NeBot (pointFilter (ult n)) :=
  neBot_iff.2 fun h ↦ by
    obtain ⟨p, hp, -⟩ := inter_realization_nonempty (F := ∅) (n := n) (by simp [h]) Pattern.empty
    exact hp

/-- Slowly oscillating functions converge along the filters of points. -/
theorem exists_tendsto (v : Ultrafilter Block) {f : ℕ → ℝ}
    (hf : QagtPartQ3.IsSlowlyOscillatingNat blockCoarse f) :
    ∃ a, Tendsto f (pointFilter v) (𝓝 a) := by
  classical
  obtain ⟨⟨M, hM⟩, hosc⟩ := hf
  let rep : Block → ℕ := fun i ↦ if h : ∃ p, blk p = i then h.choose else 0
  have hrep (p : ℕ) : blk (rep (blk p)) = blk p := by
    have h : ∃ q, blk q = blk p := ⟨p, rfl⟩
    simp only [rep, dite_eq_left h]
    exact h.choose_spec
  obtain ⟨a, -, ha⟩ := (isCompact_Icc (a := -M) (b := M)).ultrafilter_le_nhds
    (v.map (f ∘ rep)) (by
      rw [le_principal_iff]
      exact Ultrafilter.mem_map.2 (univ_mem' fun i ↦ abs_le.1 (hM (rep i))))
  refine ⟨a, Metric.tendsto_nhds.2 fun ε hε ↦ ?_⟩
  have hV : {i | dist (f (rep i)) a < ε / 2} ∈ v := ha (Metric.ball_mem_nhds a (half_pos hε))
  refine ⟨_, hV, fun m ↦ ?_⟩
  obtain ⟨B, hB⟩ := hosc (ε / 2) (half_pos hε) (near m)
    ⟨m, finite_empty.subset fun p hp ↦ hp.2 hp.1⟩
  refine (B.finite_toSet.image blk).subset ?_
  rintro i ⟨hi, hm, p, rfl, hp⟩
  refine ⟨rep (blk p), ?_, hrep p⟩
  by_contra hB'
  have h1 := hB _ hB' p (rep (blk p)) (Or.inr ⟨hrep p, by rw [hrep p, hm]⟩) (Or.inl rfl)
  apply hp
  calc dist (f p) a ≤ dist (f p) (f (rep (blk p))) + dist (f (rep (blk p))) a := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add (by rwa [Real.dist_eq]) hi
    _ = ε := add_halves ε

/-- The indicator function of the points in the `n`-th part is slowly oscillating. -/
theorem isSlowlyOscillating_part (n : ℕ) : QagtPartQ3.IsSlowlyOscillatingNat blockCoarse
    ((blk ⁻¹' part n).indicator 1) := by
  classical
  refine ⟨⟨1, fun p ↦ ?_⟩, fun ε hε E ⟨m, hm⟩ ↦ ⟨(hm.image Prod.fst).toFinset, fun x hx y z hy hz ↦
    ?_⟩⟩
  · by_cases h : p ∈ blk ⁻¹' part n <;> simp [h]
  · have key {y : ℕ} (hy : (x, y) ∈ E) : blk x = blk y := by
      have : (x, y) ∈ near m := by
        by_contra h
        exact hx (by simpa using ⟨y, hy, h⟩)
      rcases this with h | h
      · exact congrArg blk h
      · exact h.1
    have hyz : blk y = blk z := (key hy).symm.trans (key hz)
    have : (blk ⁻¹' part n).indicator (1 : ℕ → ℝ) y = (blk ⁻¹' part n).indicator 1 z := by
      simp only [indicator, mem_preimage, hyz, Pi.one_apply]
    rw [this, sub_self, abs_zero]
    exact hε

/-! ### The weak P-point -/

/-- The limit of the filters of points along a free ultrafilter on `ℕ`. -/
noncomputable def limitFilter : Filter ℕ :=
  Filter.bind (hyperfilter ℕ : Filter ℕ) fun n ↦ pointFilter (ult n)

theorem mem_limitFilter {F : Set ℕ} :
    F ∈ limitFilter ↔ ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), F ∈ pointFilter (ult n) :=
  Filter.mem_bind'

theorem independent_limitFilter : Independent ent limitFilter univ := by
  intro σ _
  rw [inf_principal_neBot_iff]
  intro F hF
  obtain ⟨n, hn⟩ := (mem_limitFilter.1 hF).exists
  exact inter_realization_nonempty hn σ

theorem limitFilter_le_cofinite : limitFilter ≤ cofinite := fun _ hF ↦
  mem_limitFilter.2 (Eventually.of_forall fun n ↦ pointFilter_le_cofinite (ult n) hF)

/-- The image of a weak P-point in the Higson corona of a metrizable finitary coarse structure
need not be a weak P-point. -/
theorem op3008 : ¬ QagtPartQ3.BanakhProtasovHigsonImageOfWeakPPointIsWeakPPoint := by
  intro H
  obtain ⟨K, _, q, hq⟩ := exists_higsonCoronaMap blockCoarse
  obtain ⟨u, hu, hOK⟩ := exists_ok_ultrafilter ent ent_mono finite_excess limitFilter
    independent_limitFilter cardinal_index
  let p : BetaNatRemainder := ⟨u, hu.trans limitFilter_le_cofinite⟩
  let w (n : ℕ) : BetaNatRemainder := ⟨Ultrafilter.of (pointFilter (ult n)),
    (Ultrafilter.of_le _).trans (pointFilter_le_cofinite _)⟩
  have hw (n : ℕ) : ((w n).val : Filter ℕ) ≤ pointFilter (ult n) := Ultrafilter.of_le _
  have hweak := H blockCoarse K q p isFinitary_blockCoarse isMetrizable_blockCoarse hq
    (OKNotT.isWeakPPoint hOK)
  obtain ⟨-, -, hqc, -, hqe⟩ := hq
  refine hweak (range fun n ↦ q (w n)) (countable_range _) ?_ ?_
  · rintro ⟨n, hn⟩
    have h1 : Tendsto ((blk ⁻¹' part n).indicator (1 : ℕ → ℝ)) ((w n).val : Filter ℕ) (𝓝 1) :=
      tendsto_const_nhds.congr' (by
        filter_upwards [hw n (preimage_mem (part_mem n))] with x hx
        simp [indicator_of_mem hx])
    have h0 : Tendsto ((blk ⁻¹' part n).indicator (1 : ℕ → ℝ)) (p.val : Filter ℕ) (𝓝 0) := by
      refine tendsto_const_nhds.congr' ?_
      have hne : ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), k ≠ n :=
        hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite
      have : (blk ⁻¹' part n)ᶜ ∈ limitFilter := by
        refine mem_limitFilter.2 (hne.mono fun k hk ↦ ?_)
        refine mem_of_superset (preimage_mem (part_mem k)) fun x hx hx' ↦ hk ?_
        exact (show _ = k from hx).symm.trans hx'
      filter_upwards [hu this] with x hx
      simp [indicator_of_notMem hx]
    exact one_ne_zero ((hqe (w n) p).1 hn _ (isSlowlyOscillating_part n) 1 0 h1 h0)
  · rw [mem_closure_iff]
    intro O hO hpO
    obtain ⟨B, hB, hBO⟩ := TowerUltrafilter.exists_basicClopen_subset (hO.preimage hqc) hpO
    have hex : ∃ n, Bᶜ ∉ pointFilter (ult n) := by
      by_contra! h
      exact Ultrafilter.compl_notMem_iff.2 hB
        (hu (mem_limitFilter.2 (Eventually.of_forall h)))
    obtain ⟨n, hn⟩ := hex
    have : NeBot (pointFilter (ult n) ⊓ 𝓟 B) := by
      rw [inf_principal_neBot_iff]
      intro F hF
      by_contra hFB
      exact hn (mem_of_superset hF fun x hx hxB ↦ hFB ⟨x, hx, hxB⟩)
    have hr := Ultrafilter.of_le (pointFilter (ult n) ⊓ 𝓟 B)
    let r : BetaNatRemainder := ⟨Ultrafilter.of (pointFilter (ult n) ⊓ 𝓟 B),
      hr.trans (inf_le_left.trans (pointFilter_le_cofinite _))⟩
    have hrq : q r = q (w n) := by
      refine (hqe r (w n)).2 fun f hf r₁ r₂ h₁ h₂ ↦ ?_
      obtain ⟨a, ha⟩ := exists_tendsto (ult n) hf
      rw [tendsto_nhds_unique h₁ (ha.mono_left (hr.trans inf_le_left)),
        tendsto_nhds_unique h₂ (ha.mono_left (hw n))]
    refine ⟨q (w n), ?_, n, rfl⟩
    rw [← hrq]
    exact hBO (show B ∈ r.val from hr (mem_inf_of_right (mem_principal_self B)))

end TopologyByExample.OpenProblems.Resolved.HigsonImage

end
