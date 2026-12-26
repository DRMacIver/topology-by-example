/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Resolved.LevelSpaces
import TopologyByExample.OpenProblems.Resolved.CircleArcs
import TopologyByExample.Spaces.LeafBundle021
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.PointGames
import Mathlib.Analysis.Real.Cardinality

/-!
# Core-compact spaces in which compact sets have empty interior

We use the spaces of levels over the plane. If nothing is missing, the space is locally compact. In
general it is core-compact, as finitely many members of an open cover of a basic open set contain
all but finitely many points of a smaller one.

Now choose the missing points so that for every nonempty open set `W` of the plane and every upper
semicontinuous real function `h` on `W` some point of the graph of `h` is missing. There are only
continuum many such functions, so we can do this with different first coordinates and irrational
second coordinates. If a compact set `K` contains a nonempty open set, then `K` has a highest point
over each point of an open set of the plane, and its level is an upper semicontinuous function.
Some point of the graph is missing, a contradiction. So the space is not weakly locally compact.

The products of these spaces with the plane are arc connected and locally arc connected, and they
are not Baire spaces, as the points of low level form dense open sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LevelSpaces

variable {M : Set ((ℝ × ℝ) × ℝ)}

/-! ### Compactness -/

private theorem Sparse.exists_between (hM : Sparse M) (z : ℝ × ℝ) {s s' : ℝ} (hs : s < s')
    {F : Set (Level M)} (hF : F.Finite) : ∃ q : Level M, base q = z ∧ s < lev q ∧ lev q < s' ∧
      q ∉ F := by
  have h₁ : {t | (z, t) ∈ M}.Subsingleton := fun t ht t' ht' ↦
    congrArg Prod.snd (hM.eq_of_fst _ ht _ ht' rfl)
  obtain ⟨t, ht, ht'⟩ := ((Ioo_infinite hs).sdiff (h₁.finite.union (hF.image lev))).nonempty
  exact ⟨⟨(z, t), fun h ↦ ht' (.inl h)⟩, rfl, ht.1, ht.2,
    fun h ↦ ht' (.inr (mem_image_of_mem lev h))⟩

theorem Sparse.coreCompactSpace (hM : Sparse M) : CoreCompactSpace (Level M) := by
  refine ⟨fun U hU x hx ↦ ?_⟩
  obtain ⟨ε, hε, s, hs, F, hF, hxF, hb⟩ := exists_box hU hx
  obtain ⟨s', hs₁, hs₂⟩ := _root_.exists_between hs
  have hVU : box (base x) (ε / 2) s' F ⊆ U := fun q hq ↦
    hb ⟨hq.1.trans (half_lt_self hε), hq.2.1.trans hs₂, hq.2.2⟩
  refine ⟨_, isOpen_box (base x) (ε / 2) s' hF, mem_box (half_pos hε) hs₁ hxF, hVU,
    fun 𝒰 ho hc ↦ ?_⟩
  have h₁ : ∀ z ∈ Metric.closedBall (base x) (ε / 2), ∃ O : 𝒰, ∃ q ∈ O.val, base q = z ∧
      s' ≤ lev q := by
    intro z hz
    obtain ⟨q, rfl, hq₁, hq₂, hqF⟩ := hM.exists_between z hs₂ hF
    obtain ⟨O, hO, hqO⟩ := hc (hb ⟨lt_of_le_of_lt hz (half_lt_self hε), hq₂, hqF⟩)
    exact ⟨⟨O, hO⟩, q, hqO, rfl, hq₁.le⟩
  obtain ⟨T, hT⟩ := finite_cover (isCompact_closedBall (base x) (ε / 2)) (s := s')
    (O := fun O : 𝒰 ↦ O.val) (fun O ↦ ho O O.property) h₁
    (V := box (base x) (ε / 2) s' F) (fun p hp ↦ ⟨hp.1.le, hp.2.1.le⟩)
    ((hVU.trans hc).trans sUnion_eq_iUnion.subset)
  refine ⟨(↑) '' (T : Set 𝒰), Subtype.coe_image_subset _ _, T.finite_toSet.image _,
    fun p hp ↦ ?_⟩
  obtain ⟨O, hO, hpO⟩ := mem_iUnion₂.1 (hT hp)
  exact ⟨O, mem_image_of_mem _ hO, hpO⟩

private theorem sparse_empty : Sparse ∅ := ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩

private theorem locallyCompactSpace : LocallyCompactSpace (Level ∅) := by
  refine ⟨fun x N hN ↦ ?_⟩
  obtain ⟨U, hUN, hU, hx⟩ := mem_nhds_iff.1 hN
  obtain ⟨ε, hε, s, hs, F, hF, hxF, hb⟩ := exists_box hU hx
  obtain ⟨s', ⟨hs₁, hs₂⟩, hs₃⟩ := ((Ioo_infinite hs).sdiff (hF.image lev)).nonempty
  let K : Set (Level ∅) := {q | dist (base q) (base x) ≤ ε / 2 ∧ lev q ≤ s' ∧ q ∉ F}
  have hK : box (base x) (ε / 2) s' F ⊆ K := fun q hq ↦ ⟨hq.1.le, hq.2.1.le, hq.2.2⟩
  refine ⟨K, mem_of_superset ((isOpen_box _ _ _ hF).mem_nhds (mem_box (half_pos hε) hs₁ hxF)) hK,
    fun q hq ↦ hUN (hb ⟨hq.1.trans_lt (half_lt_self hε), hq.2.1.trans_lt hs₂, hq.2.2⟩), ?_⟩
  refine isCompact_of_finite_subcover fun O hO hKO ↦
    finite_cover (isCompact_closedBall (base x) (ε / 2)) hO (fun z hz ↦ ?_)
      (fun p hp ↦ ⟨hp.1, hp.2.1⟩) hKO
  let q : Level ∅ := ⟨(z, s'), notMem_empty _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hKO (show q ∈ K from
    ⟨hz, le_rfl, fun h ↦ hs₃ (mem_image_of_mem lev h)⟩))
  exact ⟨i, q, hi, rfl, le_rfl⟩

/-- The set `M` contains a point of every graph of an upper semicontinuous function on a nonempty
open set. -/
private def Hits (M : Set ((ℝ × ℝ) × ℝ)) : Prop :=
  ∀ W : Set (ℝ × ℝ), IsOpen W → W.Nonempty → ∀ h : ℝ × ℝ → ℝ,
    (∀ z ∈ W, ∀ s > h z, ∀ᶠ z' in 𝓝 z, h z' < s) → ∃ z ∈ W, (z, h z) ∈ M

private theorem exists_top {K : Set (Level M)} (hK : IsCompact K) {z : ℝ × ℝ}
    (hz : ∃ q ∈ K, base q = z) : ∃ q ∈ K, base q = z ∧
      ∀ s > lev q, ∀ᶠ z' in 𝓝 z, ∀ q' ∈ K, base q' = z' → lev q' < s := by
  by_contra! hc
  let A : Set ℝ := {s | ¬∀ᶠ z' in 𝓝 z, ∀ q' ∈ K, base q' = z' → lev q' < s}
  have hA (q) (hq : q ∈ K) (hqz : base q = z) : ∃ s ∈ A, lev q < s := by
    obtain ⟨s, hs, h⟩ := hc q hq hqz
    refine ⟨s, fun h' ↦ ?_, hs⟩
    obtain ⟨z', ⟨q', h₂, h₃, h₄⟩, h₁⟩ := (h.and_eventually h').exists
    exact (h₁ q' h₂ h₃).not_ge h₄
  obtain ⟨q₀, hq₀, hqz₀⟩ := hz
  obtain ⟨s₀, hs₀, -⟩ := hA q₀ hq₀ hqz₀
  let U (i : A × Ioi (0 : ℝ)) : Set (Level M) :=
    {q | lev q < i.1} ∪ {q | (i.2 : ℝ) < dist (base q) z}
  have hU (i) : IsOpen (U i) := (isOpen_lev_lt _).union
    (isOpen_lt continuous_const (continuous_base.dist continuous_const))
  have : Nonempty (A × Ioi (0 : ℝ)) := ⟨⟨s₀, hs₀⟩, 1, one_pos⟩
  have hKU : K ⊆ ⋃ i, U i := by
    intro q hq
    by_cases hqz : base q = z
    · obtain ⟨s, hs, hqs⟩ := hA q hq hqz
      exact mem_iUnion.2 ⟨⟨⟨s, hs⟩, 1, one_pos⟩, .inl hqs⟩
    · exact mem_iUnion.2 ⟨⟨⟨s₀, hs₀⟩, dist (base q) z / 2, half_pos (dist_pos.2 hqz)⟩,
        .inr (half_lt_self (dist_pos.2 hqz))⟩
  have hdir : Directed (· ⊆ ·) U := by
    intro i j
    refine ⟨⟨max i.1 j.1, min i.2 j.2⟩, ?_, ?_⟩
    · rintro q (hq | hq)
      · exact .inl (lt_of_lt_of_le hq (Subtype.coe_le_coe.2 (le_max_left i.1 j.1)))
      · exact .inr (lt_of_le_of_lt (Subtype.coe_le_coe.2 (min_le_left i.2 j.2)) hq)
    · rintro q (hq | hq)
      · exact .inl (lt_of_lt_of_le hq (Subtype.coe_le_coe.2 (le_max_right i.1 j.1)))
      · exact .inr (lt_of_le_of_lt (Subtype.coe_le_coe.2 (min_le_right i.2 j.2)) hq)
  obtain ⟨⟨⟨s, hs⟩, δ, hδ⟩, h⟩ := hK.elim_directed_cover U hU hKU hdir
  refine hs ?_
  filter_upwards [Metric.ball_mem_nhds z hδ] with z' hz' q' hq' hqz'
  rcases h hq' with h | h
  · exact h
  · subst hqz'
    exact (lt_asymm (show dist (base q') z < δ from hz') h).elim

private theorem not_weaklyLocallyCompact (hM : Sparse M) (hH : Hits M) (p : Level M)
    {K : Set (Level M)} (hK : IsCompact K) : K ∉ 𝓝 p := by
  intro hp
  obtain ⟨U, hUK, hU, hpU⟩ := mem_nhds_iff.1 hp
  obtain ⟨ε, hε, s, hs, F, hF, hpF, hb⟩ := exists_box hU hpU
  have h₁ : ∀ z ∈ Metric.ball (base p) ε, ∃ q ∈ K, base q = z := fun z hz ↦ by
    obtain ⟨q, rfl, hq, hqF⟩ := hM.exists_over z s hF
    exact ⟨q, hUK (hb ⟨hz, hq, hqF⟩), rfl⟩
  have : Nonempty (Level M) := ⟨p⟩
  choose! t htK htz ht using fun z hz ↦ exists_top hK (h₁ z hz)
  obtain ⟨z, hz, hzM⟩ := hH _ Metric.isOpen_ball ⟨_, Metric.mem_ball_self hε⟩ (fun z ↦ lev (t z))
    fun z hz r hr ↦ by
      filter_upwards [ht z hz r hr, Metric.isOpen_ball.mem_nhds hz] with z' h h'
      exact h _ (htK z' h') (htz z' h')
  refine (t z).property ?_
  have h₂ : (t z).val = (z, lev (t z)) := Prod.ext (htz z hz) rfl
  exact h₂ ▸ hzM

/-! ### The choice of the missing points -/

private abbrev Code : Type := {U : Set (ℝ × ℝ) // IsOpen U} × (ℚ → {U : Set (ℝ × ℝ) // IsOpen U})

private theorem mk_code : #Code ≤ 𝔠 := by
  have h₁ : #{U : Set (ℝ × ℝ) // IsOpen U} ≤ 𝔠 := by
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis (ℝ × ℝ)
    have h₂ : Function.Injective fun U : {U : Set (ℝ × ℝ) // IsOpen U} ↦
        {b : B | b.val ⊆ U.val} := by
      refine fun U V h ↦ Subtype.ext ?_
      have h₃ (W : {U : Set (ℝ × ℝ) // IsOpen U}) :
          W.val = ⋃ b ∈ {b : B | b.val ⊆ W.val}, b.val := by
        refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun _ h ↦ h)
        obtain ⟨V, hv, hxv, hsub⟩ := hb.mem_nhds_iff.1 (W.property.mem_nhds hx)
        exact mem_iUnion₂.2 ⟨⟨V, hv⟩, hsub, hxv⟩
      rw [h₃ U, h₃ V]
      exact congrArg (fun S : Set B ↦ ⋃ b ∈ S, b.val) h
    refine (mk_le_of_injective h₂).trans (mk_set.trans_le ?_)
    exact (power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.2 hc)).trans_eq
      two_power_aleph0
  rw [mk_prod, lift_id, lift_id, ← power_def, mk_eq_aleph0 ℚ]
  exact (mul_le_mul' h₁ (power_le_power_right h₁)).trans_eq
    (by rw [continuum_power_aleph0, continuum_mul_self])

private theorem exists_missing : ∃ M : Set ((ℝ × ℝ) × ℝ), Sparse M ∧ Hits M := by
  classical
  let A (k : Code) : Set ℝ := {a | k.1.val.Nonempty → ∃ b, Irrational b ∧ (a, b) ∈ k.1.val}
  have hA (k : Code) : #Code ≤ #(A k) := by
    refine mk_code.trans ?_
    by_cases h : k.1.val.Nonempty
    · obtain ⟨⟨a, b⟩, hz⟩ := h
      obtain ⟨P, Q, hP, hQ, ha, hb, hPQ⟩ := isOpen_prod_iff.1 k.1.property a b hz
      obtain ⟨b', hb', hbi⟩ := dense_irrational.inter_open_nonempty Q hQ ⟨b, hb⟩
      obtain ⟨l, u, hlu, h⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hP.mem_nhds ha)
      rw [← mk_Ioo_real (hlu.1.trans hlu.2)]
      exact mk_le_mk_of_subset fun x hx _ ↦ ⟨b', hbi, hPQ ⟨h hx, hb'⟩⟩
    · rw [← mk_univ_real]
      exact mk_le_mk_of_subset fun x _ h' ↦ (h h').elim
  obtain ⟨a, ha, haA⟩ := UltraHeights.representatives A hA
  choose b hb hbk using haA
  refine ⟨{p | ∃ k, ∃ h : k.1.val.Nonempty, p.1 = (a k, b k h) ∧
    ∀ q : ℚ, p.1 ∈ (k.2 q).val ↔ p.2 < q}, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨p, t⟩ ⟨k, h, rfl, hp⟩ ⟨p', t'⟩ ⟨k', h', rfl, hp'⟩ hkk
    obtain rfl : k = k' := ha hkk
    refine Prod.ext rfl (le_antisymm ?_ ?_) <;> refine le_of_not_gt fun hlt ↦ ?_
    · obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn hlt
      exact lt_asymm hq₂ ((hp q).1 ((hp' q).2 hq₁))
    · obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn hlt
      exact lt_asymm hq₂ ((hp' q).1 ((hp q).2 hq₁))
  · rintro ⟨p, t⟩ ⟨k, h, rfl, hp⟩
    exact hb k h
  · intro W hW hWn h hh
    let k : Code := ⟨⟨W, hW⟩, fun q ↦ ⟨{z | z ∈ W ∧ h z < q}, isOpen_iff_mem_nhds.2 fun z hz ↦ by
      filter_upwards [hW.mem_nhds hz.1, hh z hz.1 q hz.2] with z' h₁ h₂ using ⟨h₁, h₂⟩⟩⟩
    exact ⟨(a k, b k hWn), hbk k hWn, k, hWn, rfl, fun q ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hbk k hWn, h⟩⟩⟩

/-- There is a core-compact T₁ space in which compact sets have empty interior. -/
theorem exists_coreCompact_t1 : ∃ (Y : Type) (_ : TopologicalSpace Y), Nonempty Y ∧ T1Space Y ∧
    CoreCompactSpace Y ∧ ∀ (p : Y) (K : Set Y), IsCompact K → K ∉ 𝓝 p := by
  obtain ⟨M, hM, hH⟩ := exists_missing
  exact ⟨Level M, inferInstance, hM.pathConnectedSpace.nonempty, inferInstance,
    hM.coreCompactSpace, fun p _ hK ↦ not_weaklyLocallyCompact hM hH p hK⟩

/-! ### The products with the plane -/

private theorem coreCompactSpace_prod [CoreCompactSpace (Level M)] :
    CoreCompactSpace (ℂ × Level M) :=
  have : CoreCompactSpace ℂ := coreCompactSpace_of_locallyCompactSpace
  inferInstance

section Product

private theorem Sparse.locallyArcConnectedSpace (hM : Sparse M) :
    LocallyArcConnectedSpace (ℂ × Level M) :=
  CircleArcs.locallyArcConnectedSpace fun y U hU hy ↦ by
    obtain ⟨ε, hε, s, hs, F, hF, hyF, hb⟩ := exists_box hU hy
    exact ⟨_, hb, isOpen_box _ _ _ hF, mem_box hε hs hyF,
      hM.isPathConnected hF (mem_box hε hs hyF)⟩

private theorem Sparse.not_baire (hM : Sparse M) : ¬BaireSpace (ℂ × Level M) := by
  intro h
  have h₁ : Dense (⋂ n : ℕ, {p : ℂ × Level M | lev p.2 < -n}) := by
    refine dense_iInter_of_isOpen (fun n ↦ (isOpen_lev_lt _).preimage continuous_snd) fun n ↦ ?_
    refine dense_iff_inter_open.2 fun U hU ⟨⟨z, y⟩, hy⟩ ↦ ?_
    obtain ⟨q, hq, hqn⟩ := hM.exists_lev_lt (hU.preimage (Continuous.prodMk_right z)) hy (-n)
    exact ⟨(z, q), hq, hqn⟩
  have := hM.pathConnectedSpace
  obtain ⟨p, hp⟩ := h₁.nonempty
  obtain ⟨n, hn⟩ := exists_nat_gt (-lev p.2)
  have h₂ : lev p.2 < -n := mem_iInter.1 hp n
  linarith

private theorem prod_not_weaklyLocallyCompact (hM : Sparse M) (hH : Hits M) :
    ¬WeaklyLocallyCompactSpace (ℂ × Level M) := by
  intro h
  obtain ⟨p⟩ := hM.pathConnectedSpace.nonempty
  obtain ⟨K, hK, hp⟩ := h.exists_compact_mem_nhds ((0 : ℂ), p)
  exact not_weaklyLocallyCompact hM hH p (hK.image continuous_snd)
    (isOpenMap_snd.image_mem_nhds hp)

end Product

open FrontierMined

/-- **TBE-OP-11377**: some locally arc connected locally compact space is not strongly Choquet. -/
theorem op11377 : RankedTriple0552 :=
  ⟨ℂ × Level ∅, inferInstance, sparse_empty.locallyArcConnectedSpace,
    have := locallyCompactSpace
    inferInstance, fun h ↦ sparse_empty.not_baire (StronglyChoquetSpace.baire (h := h))⟩

/-- **TBE-OP-11317**: some locally arc connected core-compact space is not a Baire space. -/
theorem op11317 : RankedTriple0257 :=
  ⟨ℂ × Level ∅, inferInstance, sparse_empty.not_baire,
    have := sparse_empty.coreCompactSpace
    coreCompactSpace_prod, sparse_empty.locallyArcConnectedSpace⟩

/-- **TBE-OP-11216**: some arc connected core-compact space is not weakly locally compact. -/
theorem op11216 : Curated100Frontier11216 := by
  obtain ⟨M, hM, hH⟩ := exists_missing
  have := hM.pathConnectedSpace
  have := hM.coreCompactSpace
  exact ⟨ℂ × Level M, inferInstance, CircleArcs.arcConnectedSpace, coreCompactSpace_prod,
    prod_not_weaklyLocallyCompact hM hH⟩

/-- **TBE-OP-11218**: some locally arc connected core-compact space is not weakly locally
compact. -/
theorem op11218 : Curated100Frontier11218 := by
  obtain ⟨M, hM, hH⟩ := exists_missing
  have := hM.coreCompactSpace
  exact ⟨ℂ × Level M, inferInstance, coreCompactSpace_prod, hM.locallyArcConnectedSpace,
    prod_not_weaklyLocallyCompact hM hH⟩

/-- **TBE-OP-11217**: some locally arc connected core-compact space is not locally compact. -/
theorem op11217 : Curated100Frontier11217 := by
  obtain ⟨X, _, h₁, h₂, h₃⟩ := op11218
  exact ⟨X, inferInstance, h₁, h₂, fun _ ↦ h₃ inferInstance⟩

/-- **TBE-OP-11350**: some arc connected core-compact space is not locally compact. -/
theorem op11350 : RankedTriple0426 := by
  obtain ⟨X, _, h₁, h₂, h₃⟩ := op11216
  exact ⟨X, inferInstance, h₁, h₂, fun _ ↦ h₃ inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.LevelSpaces
