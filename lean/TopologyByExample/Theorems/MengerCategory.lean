/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParacompactStrategy
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.TelgarskyMenger

/-!
# Open regions from Menger and Rothberger strategies

If no open region has a finite dense subfamily from each cover, construct successive
dense open unions of disjoint patches labelled by histories of the game. A point in all
these unions determines a play in which every response misses that point.
For a Rothberger strategy, each response is a singleton. Its member has
closure containing the entire region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatE

variable {X : Type*} [TopologicalSpace X]

private structure Level (X : Type*) [TopologicalSpace X] where
  patches : Set (Set X)
  op : ∀ V ∈ patches, IsOpen V
  pair : patches.PairwiseDisjoint id
  dense : Dense (⋃₀ patches)
  play : patches → ℕ → Set (Set X)
  legal : ∀ V i, CoverGames.Legal .point (play V i)

private def Follows (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (n : ℕ)
    (d : Level X) (V : Set X) (p : ℕ → Set (Set X)) : Prop :=
  Disjoint V (⋃₀ F p n) ∧ ∀ W : d.patches, (V ∩ W.val).Nonempty →
    ∀ i < n, p i = d.play W i

private theorem nextLevel {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (h : ∀ p n, (∀ i < n, CoverGames.Legal .point (p i)) →
      ¬ (interior (kset F p n)).Nonempty)
    (n : ℕ) (d : Level X) :
    ∃ e : Level X, ∀ V : e.patches, Follows F n d V.val (e.play V) := by
  let G : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧
    ∃ p : ℕ → Set (Set X), (∀ i, CoverGames.Legal .point (p i)) ∧ Follows F n d V p}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set X) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  choose p hp hf using fun V : D ↦ (hD.prop.1 V.property).2.2
  refine ⟨⟨D, fun _ h ↦ (hD.prop.1 h).1, hD.prop.2, ?_, p, hp⟩, hf⟩
  refine dense_iff_inter_open.mpr fun O ho hOn ↦ ?_
  obtain ⟨x, hx, hx'⟩ := d.dense.inter_open_nonempty O ho hOn
  obtain ⟨W, hw', hxw⟩ := mem_sUnion.mp hx'
  let P : d.patches := ⟨W, hw'⟩
  have hl : ∀ i < n, CoverGames.Legal .point (d.play P i) := fun i _ ↦ d.legal P i
  have hopen := ho.inter (d.op W hw')
  have hns : ¬ O ∩ W ⊆ kset F (d.play P) n := by
    intro hs
    exact h _ _ hl ⟨x, interior_maximal hs hopen ⟨hx, hxw⟩⟩
  obtain ⟨y, hy, hmiss⟩ := not_subset.mp hns
  rw [kset, mem_iInter, not_forall] at hmiss
  obtain ⟨U, hu⟩ := hmiss
  let V := (O ∩ W) ∩ (closure (resp F (d.play P) n U.val))ᶜ
  have hv : V ∈ G := by
    refine ⟨hopen.inter isClosed_closure.isOpen_compl, ⟨y, hy, hu⟩, extend (d.play P) n U.val,
      extend_legal hl U.property, disjoint_left.mpr fun _ ha hb ↦ ha.2 (subset_closure hb), ?_⟩
    rintro Q ⟨z, hz, hzq⟩ i hi
    have he : P = Q := Subtype.ext (by
      by_contra hn
      exact disjoint_left.mp (d.pair hw' Q.property hn) hz.1.2 hzq)
    rw [← he, extend_of_lt hi]
  by_contra hn
  have hdis : ∀ T ∈ D, Disjoint V T := fun T hT ↦ disjoint_left.mpr fun t ht htT ↦
    hn ⟨t, ht.1.1, mem_sUnion.mpr ⟨T, hT, htT⟩⟩
  have hi : insert V D ⊆ G ∧ (insert V D).PairwiseDisjoint id :=
    ⟨insert_subset hv hD.prop.1, hD.prop.2.insert fun T h _ ↦ hdis T h⟩
  exact hv.2.1.ne_empty (disjoint_self.mp (hdis V (hD.2 hi (subset_insert _ _) (mem_insert V D))))

private theorem exists_interior_kset {r : CoverGames.Size}
    (hw : CoverGames.Wins .point r .history X) (hm : ¬ IsMeagre (univ : Set X)) :
    ∃ F : (ℕ → Set (Set X)) → ℕ → Set (Set X),
      (∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
        ∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧
      ∃ p n, (∀ i < n, CoverGames.Legal .point (p i)) ∧ (interior (kset F p n)).Nonempty := by
  obtain ⟨F, hF, hwin⟩ := hw.out
  refine ⟨F, fun U hl ↦ (hwin U hl).1, ?_⟩
  by_contra hno
  have h (p : ℕ → Set (Set X)) (n : ℕ) (hl : ∀ i < n, CoverGames.Legal .point (p i)) :
      ¬ (interior (kset F p n)).Nonempty := fun hp ↦ hno ⟨p, n, hl, hp⟩
  have hu : CoverGames.Legal .point ({univ} : Set (Set X)) := by
    refine ⟨singleton_nonempty _, ?_, fun h ↦ (h rfl).elim, fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩
    rintro _ rfl
    exact isOpen_univ
  let first : Level X := ⟨{univ}, by simp, by simp, by simp, fun _ _ ↦ {univ}, fun _ _ ↦ hu⟩
  choose next hnext using nextLevel h
  let d : ℕ → Level X := Nat.rec first next
  have hs (n : ℕ) (V : (d (n + 1)).patches) :
      Follows F n (d n) V.val ((d (n + 1)).play V) := hnext n (d n) V
  have hr : (⋂ n, ⋃₀ (d n).patches) ∈ residual X :=
    countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (isOpen_sUnion (d n).op) (d n).dense
  have hne : (⋂ n, ⋃₀ (d n).patches).Nonempty := by
    by_contra hn
    exact hm (mem_of_superset hr fun x hx ↦ (hn ⟨x, hx⟩).elim)
  obtain ⟨x, hx⟩ := hne
  choose v hv hxv using fun n ↦ mem_sUnion.mp (mem_iInter.mp hx n)
  let V (n : ℕ) : (d n).patches := ⟨v n, hv n⟩
  let q (n : ℕ) := (d (n + 1)).play (V (n + 1)) n
  have he (i n : ℕ) (hi : i ≤ n) : q i = (d (n + 1)).play (V (n + 1)) i := by
    induction n, hi using Nat.le_induction with
    | base => rfl
    | succ m him ih =>
      exact ih.trans ((hs (m + 1) (V (m + 2))).2 (V (m + 1))
        ⟨x, hxv _, hxv _⟩ i (Nat.lt_succ_of_le him)).symm
  obtain ⟨u, hum, hxu⟩ := (hwin q (fun n ↦ (d (n + 1)).legal (V (n + 1)) n)).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hum
  rw [hF q _ n (fun i hi ↦ he i n hi)] at hn
  exact disjoint_left.mp (hs n (V (n + 1))).1 (hxv _) ⟨u, hn, hxu rfl⟩

/-- A nonmeagre space with a winning Menger strategy has a nonempty open region
on which each open cover admits a finite subfamily with dense union. -/
theorem exists_open_finite_dense_of_secondCategory
    (hw : CoverGames.Wins .point .fin .history X) (hm : ¬ IsMeagre (univ : Set X)) :
    ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ ∀ U : Set (Set X), CoverGames.Legal .point U →
      ∃ D ⊆ U, D.Finite ∧ W ⊆ closure (⋃₀ D) := by
  obtain ⟨F, hf, p, n, hp, hn⟩ := exists_interior_kset hw hm
  refine ⟨_, isOpen_interior, hn, fun U hu ↦ ?_⟩
  obtain ⟨hsub, hfin⟩ := hf (extend p n U) (extend_legal hp hu) n
  rw [extend_of_le le_rfl] at hsub
  exact ⟨_, hsub, hfin, fun _ hx ↦ mem_iInter.mp (interior_subset hx) ⟨U, hu⟩⟩

/-- A nonmeagre paracompact space with a winning Menger strategy has a compact
neighbourhood of some point. -/
theorem not_nowhereLocallyCompact_of_paracompact_strategicallyMenger [ParacompactSpace X]
    (hw : CoverGames.Wins .point .fin .history X) (hm : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X := by
  intro h
  obtain ⟨F, hf, p, n, hp, hn⟩ := exists_interior_kset hw hm
  exact hn.ne_empty (h.out _ (isCompact_kset_of_paracompact hf hp))

/-- If each open cover admits a member dense on a nonempty open region, the region
lies in every regular open neighbourhood of a single point. -/
theorem exists_point_of_dense_member {W : Set X} (ho : IsOpen W) (hn : W.Nonempty)
    (hd : ∀ U : Set (Set X), CoverGames.Legal .point U → ∃ u ∈ U, W ⊆ closure u) :
    ∃ x : X, ∀ U : Set X, IsRegularOpen U → x ∈ U → W ⊆ U := by
  by_contra! h
  choose U hu hx hbad using h
  have hl := legal_range ⟨hn.choose⟩ (fun x ↦ (hu x).isOpen) hx
  obtain ⟨_, ⟨x, rfl⟩, hinc⟩ := hd _ hl
  exact hbad x ((interior_maximal hinc ho).trans
    (show interior (closure (U x)) = U x from hu x).subset)

/-- In a semi-Hausdorff space only the point itself belongs to every regular open
neighbourhood of that point. -/
theorem singleton_of_region [SemiHausdorffSpace X] {W : Set X} {x : X} (hn : W.Nonempty)
    (h : ∀ U : Set X, IsRegularOpen U → x ∈ U → W ⊆ U) : W = {x} := by
  have he (y : X) (hy : y ∈ W) : x = y := by
    by_contra hne
    obtain ⟨V, hv, hx, hny⟩ := SemiHausdorffSpace.out hne
    exact hny (h V hv hx hy)
  obtain ⟨z, hz⟩ := hn
  exact Subset.antisymm (fun y hy ↦ (he y hy).symm)
    (singleton_subset_iff.mpr ((he z hz).symm ▸ hz))

/-- In a semiregular space a common nonempty open region in all regular open
neighbourhoods of a point lies in a compact set. -/
theorem not_nowhere_of_region [SemiregularSpace X] {W : Set X} {x : X}
    (ho : IsOpen W) (hn : W.Nonempty) (h : ∀ U : Set X, IsRegularOpen U → x ∈ U → W ⊆ U) :
    ¬ NowhereLocallyCompactSpace X := by
  let K := {y : X | ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U}
  have hs : W ⊆ K := by
    intro y hy U hu hx
    obtain ⟨V, hv, hxv, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact hs (h V hv hxv hy)
  have hk : IsCompact K := by
    refine isCompact_of_finite_subcover fun U hu hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show x ∈ K from fun _ _ hx ↦ hx))
    exact ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp, hy _ (hu i) hi⟩⟩
  intro hno
  exact (hn.mono (interior_maximal hs ho)).ne_empty (hno.out K hk)

/-- In a strategically Rothberger space of second category there is a nonempty
open region contained in every regular open neighbourhood of some point. -/
theorem exists_region_of_strategicallyRothberger
    (hw : CoverGames.Wins .point .one .history X) (hm : ¬ IsMeagre (univ : Set X)) :
    ∃ (W : Set X) (x : X), IsOpen W ∧ W.Nonempty ∧
      ∀ U : Set X, IsRegularOpen U → x ∈ U → W ⊆ U := by
  obtain ⟨F, hf, p, n, hp, hn⟩ := exists_interior_kset hw hm
  have hd (U : Set (Set X)) (hl : CoverGames.Legal .point U) :
      ∃ u ∈ U, interior (kset F p n) ⊆ closure u := by
    obtain ⟨hsub, u, he⟩ := hf (extend p n U) (extend_legal hp hl) n
    rw [extend_of_le le_rfl, he, singleton_subset_iff] at hsub
    refine ⟨u, hsub, fun y hy ↦ ?_⟩
    have : y ∈ closure (resp F p n U) := mem_iInter.mp (interior_subset hy) ⟨_, hl⟩
    rwa [resp, he, sUnion_singleton] at this
  obtain ⟨x, hx⟩ := exists_point_of_dense_member isOpen_interior hn hd
  exact ⟨_, x, isOpen_interior, hn, hx⟩

/-- A semi-Hausdorff strategically Rothberger space of second category
has an isolated point. -/
theorem isolated_of_strategicallyRothberger [SemiHausdorffSpace X]
    (hw : CoverGames.Wins .point .one .history X) (hm : ¬ IsMeagre (univ : Set X)) :
    HasIsolatedPoint X := by
  obtain ⟨W, x, ho, hn, h⟩ := exists_region_of_strategicallyRothberger hw hm
  exact ⟨x, singleton_of_region hn h ▸ ho⟩

/-- In a semiregular strategically Rothberger space of second category
some compact set has nonempty interior. -/
theorem not_nowhere_of_strategicallyRothberger [SemiregularSpace X]
    (hw : CoverGames.Wins .point .one .history X) (hm : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨W, x, ho, hn, h⟩ := exists_region_of_strategicallyRothberger hw hm
  exact not_nowhere_of_region ho hn h

end TopologyByExample.SatE
