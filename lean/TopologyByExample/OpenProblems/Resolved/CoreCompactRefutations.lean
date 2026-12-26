/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Theorems.WayBelowUltrafilter
import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Topology.Compactness.Compact

/-!
# Core-compact spaces that are locally compact

Two theorems without separation axioms.

*Unique sequential limits.* Let `V (n + 1)` be way below `V n` for all `n`, and let `W` be an open
set which contains no `V n`. A minimal closed set `F` disjoint from `W` that meets all `V n` exists
by Zorn's lemma, and any choice of points of `F ∩ V n` converges to every point of `F`. So `F` is a
single point and lies in all `V n`. It follows that the intersection of the sets `V n` is compact.
Sequentially discrete spaces have unique sequential limits.

*P-spaces.* If `V` is way below `U` then there is a finite subset `F` of `U` such that every open
set that contains `F` contains `V`. This is proved for the subsets of `V` along a well-order: from
finite sets for the initial segments one obtains a finite set for the union, either as limits
along an ultrafilter, if the numbers of points are bounded on a cofinal set, or by the case of
countable sets, which uses the P-space property. The intersection of the open sets that contain
`F` is a compact neighbourhood.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CoreCompactRefutations

open FrontierMined

variable {X : Type} [TopologicalSpace X]

theorem isCompact_of_wayBelow {S : Set X} (h : WayBelowOpen S S) : IsCompact S := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hS ↦ ?_
  obtain ⟨ℱ, h1, h2, h3⟩ := h.2 (range U) (forall_mem_range.mpr hU) (sUnion_range U ▸ hS)
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨∅, by simpa using hS⟩
  have h4 : ∀ W ∈ ℱ, ∃ i, U i = W := fun W hW ↦ h1 hW
  choose! i hi using h4
  refine ⟨h2.toFinset.image i, fun x hx ↦ ?_⟩
  obtain ⟨W, hW, hxW⟩ := h3 hx
  refine mem_iUnion₂.mpr ⟨i W, Finset.mem_image_of_mem i (h2.mem_toFinset.mpr hW), ?_⟩
  exact (hi W hW).symm ▸ hxW

/-! ### Unique sequential limits -/

omit [TopologicalSpace X] in
private theorem exists_subset_compl {c : Set (Set X)} (hc : IsChain (· ⊆ ·) c) (hne : c.Nonempty)
    {ℱ : Set (Set X)} (hf : ℱ.Finite) : ℱ ⊆ compl '' c → ∃ F ∈ c, ⋃₀ ℱ ⊆ Fᶜ := by
  refine Set.Finite.induction_on
    (motive := fun ℱ _ ↦ ℱ ⊆ compl '' c → ∃ F ∈ c, ⋃₀ ℱ ⊆ Fᶜ) ℱ hf ?_ ?_
  · obtain ⟨F, hF⟩ := hne
    exact fun _ ↦ ⟨F, hF, by simp⟩
  · intro A ℱ _ _ ih h
    obtain ⟨F, hF, hs⟩ := ih ((subset_insert _ _).trans h)
    obtain ⟨G, hG, rfl⟩ := h (mem_insert _ _)
    obtain hFG | hGF := hc.total hF hG
    · exact ⟨F, hF, by
        rw [sUnion_insert]
        exact union_subset (compl_subset_compl.mpr hFG) hs⟩
    · exact ⟨G, hG, by
        rw [sUnion_insert]
        exact union_subset subset_rfl (hs.trans (compl_subset_compl.mpr hGF))⟩

/-- An open set that contains the intersection of a sequence, each member of which is way below the
preceding one, contains a member of the sequence. -/
theorem exists_subset [UniqueSequentialLimitsSpace X] {V : ℕ → Set X}
    (hw : ∀ n, WayBelowOpen (V (n + 1)) (V n)) {W : Set X} (hW : IsOpen W)
    (hVW : ⋂ n, V n ⊆ W) : ∃ n, V n ⊆ W := by
  by_contra! hno
  have hanti : Antitone V := antitone_nat_of_succ_le fun n ↦ (hw n).1
  obtain ⟨F, hFW, hF⟩ := zorn_superset_nonempty
    {F : Set X | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty} (by
      intro c hcS hc hcne
      refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, fun n ↦ ?_⟩,
        fun F hF ↦ sInter_subset_of_mem hF⟩
      by_contra he
      obtain ⟨ℱ, hℱ, hfin, hcov⟩ := (hw n).2 (compl '' c)
        (by rintro _ ⟨F, hF, rfl⟩; exact (hcS hF).1.isOpen_compl)
        (fun x hx ↦ by
          by_contra hn
          refine he ⟨x, fun F hF ↦ ?_, hx⟩
          by_contra hxF
          exact hn ⟨Fᶜ, mem_image_of_mem _ hF, hxF⟩)
      obtain ⟨F, hF, hs⟩ := exists_subset_compl hc hcne hfin hℱ
      obtain ⟨x, hxF, hxV⟩ := (hcS hF).2 (n + 1)
      exact hs (hcov hxV) hxF) Wᶜ ⟨hW.isClosed_compl, fun n ↦ by
        obtain ⟨x, hx, hxW⟩ := not_subset.mp (hno n)
        exact ⟨x, hxW, hx⟩⟩
  choose x hx using hF.prop.2
  have ht : ∀ y ∈ F, Tendsto x atTop (𝓝 y) := by
    intro y hy
    refine tendsto_nhds.mpr fun O hO hyO ↦ ?_
    by_contra hn
    have hS : F \ O ∈ {F : Set X | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty} := by
      refine ⟨hF.prop.1.sdiff hO, fun n ↦ ?_⟩
      by_contra he
      refine hn (mem_atTop_sets.mpr ⟨n, fun m hm ↦ ?_⟩)
      by_contra hxO
      exact he ⟨x m, ⟨(hx m).1, hxO⟩, hanti hm (hx m).2⟩
    exact (hF.le_of_le hS sdiff_subset hy).2 hyO
  exact hFW (hx 0).1 (hVW (mem_iInter.mpr fun n ↦
    UniqueSequentialLimitsSpace.eq_of_tendsto (ht _ (hx n).1) (ht _ (hx 0).1) ▸ (hx n).2))

/-- A core-compact space with unique sequential limits is locally compact. -/
theorem locallyCompact_of_unique [CoreCompactSpace X] [UniqueSequentialLimitsSpace X] :
    LocallyCompactSpace X := by
  refine ⟨fun x N hN ↦ ?_⟩
  obtain ⟨U, hUN, hU, hxU⟩ := mem_nhds_iff.mp hN
  obtain ⟨V, hV, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hxU
  let S : Type := {A : Set X // IsOpen A ∧ WayBelowOpen V A}
  have hstep (A : S) : ∃ B : S, WayBelowOpen B.val A.val := by
    obtain ⟨W, hW, h1, h2⟩ := CoreCompactSpace.interpolate A.property.1 A.property.2
    exact ⟨⟨W, hW, h1⟩, h2⟩
  choose next hnext using hstep
  let A : ℕ → S := fun n ↦ Nat.rec ⟨U, hU, hVU⟩ (fun _ B ↦ next B) n
  have hw (n : ℕ) : WayBelowOpen (A (n + 1)).val (A n).val := hnext (A n)
  refine ⟨⋂ n, (A n).val, mem_of_superset (hV.mem_nhds hxV)
    (subset_iInter fun n ↦ (A n).property.2.1), (iInter_subset _ 0).trans hUN, ?_⟩
  refine isCompact_of_wayBelow ⟨subset_rfl, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_subset hw (isOpen_sUnion h𝒰) hcov
  obtain ⟨ℱ, h1, h2, h3⟩ := (hw n).2 𝒰 h𝒰 hn
  exact ⟨ℱ, h1, h2, (iInter_subset _ (n + 1)).trans h3⟩

theorem unique_of_sequentiallyDiscrete [SequentiallyDiscreteSpace X] :
    UniqueSequentialLimitsSpace X := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  obtain ⟨n, hn⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto u a ha).and
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u b hb)).exists
  exact hn.1.symm.trans hn.2

/-- There is no core-compact space with unique sequential limits that is not locally compact. -/
public theorem op9850 : ¬ Curated100Frontier9850 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyCompact_of_unique

/-- There is no core-compact space with unique sequential limits that is not weakly locally
compact. -/
public theorem op10082 : ¬ Curated100Frontier10082 := by
  rintro ⟨X, _, _, _, h⟩
  have : LocallyCompactSpace X := locallyCompact_of_unique
  exact h inferInstance

/-- There is no sequentially discrete core-compact space that is not locally compact. -/
public theorem op9120 : ¬ Curated100Frontier9120 := by
  rintro ⟨X, _, _, _, h⟩
  have : UniqueSequentialLimitsSpace X := unique_of_sequentiallyDiscrete
  exact h locallyCompact_of_unique

/-- There is no sequentially discrete core-compact space that is not weakly locally compact. -/
public theorem op8763 : ¬ Curated100Frontier8763 := by
  rintro ⟨X, _, _, _, h⟩
  have : UniqueSequentialLimitsSpace X := unique_of_sequentiallyDiscrete
  have : LocallyCompactSpace X := locallyCompact_of_unique
  exact h inferInstance

/-! ### P-spaces -/

/-- Each point of `E` lies in all neighbourhoods of some point of `F`. -/
def Covers (F E : Set X) : Prop := ∀ e ∈ E, ∃ u ∈ F, e ⤳ u

theorem exists_finite_of_countable [PSpace X] {V U : Set X} (hVU : WayBelowOpen V U) {E : Set X}
    (hE : E.Countable) (hEV : E ⊆ V) : ∃ F ⊆ U, F.Finite ∧ Covers F E := by
  have h (u : X) (e : X) : ∃ N : Set X, IsOpen N ∧ u ∈ N ∧ (e ∈ N → e ⤳ u) := by
    by_cases heu : e ⤳ u
    · exact ⟨univ, isOpen_univ, mem_univ _, fun _ ↦ heu⟩
    · rw [specializes_iff_forall_open] at heu
      push Not at heu
      obtain ⟨N, hN, hu, he⟩ := heu
      exact ⟨N, hN, hu, fun h ↦ (he h).elim⟩
  choose N hN hu hNe using h
  have := hE.to_subtype
  let M (u : X) : Set X := ⋂ e : E, N u e
  obtain ⟨ℱ, hℱ, hfin, hcov⟩ := hVU.2 (M '' U)
    (by rintro _ ⟨u, _, rfl⟩; exact PSpace.isOpen_iInter _ fun e ↦ hN u e)
    fun u hu' ↦ ⟨_, ⟨u, hu', rfl⟩, mem_iInter.mpr fun e ↦ hu u e⟩
  obtain ⟨F, hFU, hF, rfl⟩ := (exists_subset_image_finite_and (p := fun s ↦ s = ℱ)).mp
    ⟨ℱ, hℱ, hfin, rfl⟩
  refine ⟨F, hFU, hF, fun e he ↦ ?_⟩
  obtain ⟨_, ⟨u, huF, rfl⟩, heM⟩ := hcov (hEV he)
  exact ⟨u, huF, hNe u e (mem_iInter.mp heM ⟨e, he⟩)⟩

/-- Passing from finite sets for the initial segments to a finite set for all points. -/
theorem exists_finite_of_segments [PSpace X] {J : Type} [LinearOrder J] {V U : Set X}
    (hVU : WayBelowOpen V U) (e : J → X) (F : J → Set X) (hFV : ∀ j, F j ⊆ V)
    (hF : ∀ j, (F j).Finite) (hcov : ∀ i j, i ≤ j → ∃ u ∈ F j, e i ⤳ u) :
    ∃ F ⊆ U, F.Finite ∧ Covers F (range e) := by
  rcases isEmpty_or_nonempty J with hJ | hJ
  · exact ⟨∅, empty_subset _, finite_empty, by rintro _ ⟨j, -⟩; exact (hJ.false j).elim⟩
  by_cases hbd : ∃ n : ℕ, ∃ᶠ j in atTop, (F j).ncard ≤ n
  · obtain ⟨n, hn⟩ := hbd
    have hf (j : J) : ∃ f : Fin (n + 1) → X, (∀ i, f i ∈ F j) ∧
        ((F j).ncard ≤ n → F j ⊆ range f) := by
      obtain ⟨v, hv, -⟩ := hcov j j le_rfl
      by_cases hjn : (F j).ncard ≤ n
      · have := (hF j).fintype
        have : Nonempty (F j) := ⟨⟨v, hv⟩⟩
        have h1 : Fintype.card (F j) ≤ Fintype.card (Fin (n + 1)) := by
          rw [Fintype.card_fin, ← Nat.card_eq_fintype_card]
          exact hjn.trans n.le_succ
        obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le h1
        refine ⟨fun i ↦ (Function.invFun g i).val, fun i ↦ (Function.invFun g i).property,
          fun _ w hw ↦ ⟨g ⟨w, hw⟩, ?_⟩⟩
        exact congrArg Subtype.val (Function.leftInverse_invFun g.injective ⟨w, hw⟩)
      · exact ⟨fun _ ↦ v, fun _ ↦ hv, fun h ↦ (hjn h).elim⟩
    choose f hfF hfr using hf
    have : NeBot (atTop ⊓ 𝓟 {j | (F j).ncard ≤ n}) := frequently_mem_iff_neBot.mp hn
    let p : Ultrafilter J := Ultrafilter.of (atTop ⊓ 𝓟 {j | (F j).ncard ≤ n})
    have hp : (p : Filter J) ≤ atTop ⊓ 𝓟 {j | (F j).ncard ≤ n} := Ultrafilter.of_le _
    have hlim (i : Fin (n + 1)) : ∃ u ∈ U, Tendsto (fun j ↦ f j i) p (𝓝 u) :=
      hVU.ultrafilter (p := p.map fun j ↦ f j i)
        (Ultrafilter.mem_map.mpr (Eventually.of_forall fun j ↦ hFV j (hfF j i)))
    choose u huU hu using hlim
    refine ⟨range u, range_subset_iff.mpr huU, finite_range u, ?_⟩
    rintro _ ⟨j₀, rfl⟩
    have h1 : ∀ᶠ j in (p : Filter J), ∃ i, e j₀ ⤳ f j i := by
      have h2 : ∀ᶠ j in (p : Filter J), j₀ ≤ j := hp (mem_inf_of_left (mem_atTop j₀))
      have h3 : ∀ᶠ j in (p : Filter J), (F j).ncard ≤ n :=
        hp (mem_inf_of_right (mem_principal_self _))
      filter_upwards [h2, h3] with j hj hjn
      obtain ⟨v, hv, hev⟩ := hcov j₀ j hj
      obtain ⟨i, rfl⟩ := hfr j hjn hv
      exact ⟨i, hev⟩
    obtain ⟨i, hi⟩ := Ultrafilter.eventually_exists_iff.mp h1
    refine ⟨u i, ⟨i, rfl⟩, specializes_iff_forall_open.mpr fun N hN huN ↦ ?_⟩
    obtain ⟨j, hj1, hj2⟩ := (hi.and ((hu i).eventually (hN.mem_nhds huN))).exists
    exact hj1.mem_open hN hj2
  · push Not at hbd
    have h1 (n : ℕ) : ∃ b, ∀ j ≥ b, n < (F j).ncard := eventually_atTop.mp (hbd n)
    choose b hb using h1
    have h2 (j : J) : ∃ n, j ≤ b n := by
      by_contra! h
      exact lt_irrefl _ (hb (F j).ncard j (h _).le)
    obtain ⟨G, hGU, hG, hGc⟩ := exists_finite_of_countable hVU (E := ⋃ n, F (b n))
      (countable_iUnion fun n ↦ (hF _).countable) (iUnion_subset fun n ↦ hFV _)
    refine ⟨G, hGU, hG, ?_⟩
    rintro _ ⟨j, rfl⟩
    obtain ⟨n, hn⟩ := h2 j
    obtain ⟨v, hv, hev⟩ := hcov j _ hn
    obtain ⟨w, hw, hvw⟩ := hGc v (mem_iUnion.mpr ⟨n, hv⟩)
    exact ⟨w, hw, hev.trans hvw⟩

theorem exists_finite [PSpace X] [CoreCompactSpace X] {V U : Set X} (hU : IsOpen U)
    (hVU : WayBelowOpen V U) : ∃ F ⊆ U, F.Finite ∧ Covers F V := by
  obtain ⟨_, _⟩ := exists_wellFoundedLT V
  have key (ξ : V) : ∀ U, IsOpen U → WayBelowOpen V U →
      ∃ F ⊆ U, F.Finite ∧ ∀ i ≤ ξ, ∃ u ∈ F, (i : X) ⤳ u := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      intro U hU hVU
      obtain ⟨W, hW, hVW, hWU⟩ := CoreCompactSpace.interpolate hU hVU
      have h1 (j : Iio ξ) := ih j.val j.property W hW hVW
      choose F hFW hF hFc using h1
      obtain ⟨G, hGU, hG, hGc⟩ := exists_finite_of_segments hWU (fun j : Iio ξ ↦ (j.val : X)) F hFW
        hF fun i j hij ↦ hFc j i.val hij
      refine ⟨insert ξ.val G, insert_subset (hVU.1 ξ.property) hGU, hG.insert _, fun i hi ↦ ?_⟩
      rcases hi.eq_or_lt with rfl | hi
      · exact ⟨_, mem_insert _ _, specializes_rfl⟩
      · obtain ⟨u, hu, h⟩ := hGc _ ⟨⟨i, hi⟩, rfl⟩
        exact ⟨u, mem_insert_of_mem _ hu, h⟩
  obtain ⟨W, hW, hVW, hWU⟩ := CoreCompactSpace.interpolate hU hVU
  have h1 (j : V) := key j W hW hVW
  choose F hFW hF hFc using h1
  obtain ⟨G, hGU, hG, hGc⟩ := exists_finite_of_segments hWU (fun j : V ↦ (j : X)) F hFW
    hF fun i j hij ↦ hFc j i hij
  exact ⟨G, hGU, hG, fun e he ↦ hGc e ⟨⟨e, he⟩, rfl⟩⟩

/-- A core-compact P-space is locally compact. -/
theorem locallyCompact_of_pSpace [PSpace X] [CoreCompactSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x N hN ↦ ?_⟩
  obtain ⟨U, hUN, hU, hxU⟩ := mem_nhds_iff.mp hN
  obtain ⟨V, hV, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hxU
  obtain ⟨F, hFU, hF, hc⟩ := exists_finite hU hVU
  refine ⟨{e | ∃ u ∈ F, e ⤳ u}, mem_of_superset (hV.mem_nhds hxV) hc, ?_, ?_⟩
  · rintro e ⟨u, hu, heu⟩
    exact hUN (heu.mem_open hU (hFU hu))
  · have h1 : {e | ∃ u ∈ F, e ⤳ u} = nhdsKer F := by
      ext e
      exact mem_nhdsKer_iff_specializes.symm
    exact h1 ▸ IsCompact.nhdsKer_iff.mpr hF.isCompact

/-- There is no core-compact P-space that is not locally compact. -/
public theorem op10668 : ¬ Curated100Frontier10668 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyCompact_of_pSpace

/-- There is no core-compact P-space that is not weakly locally compact. -/
public theorem op10576 : ¬ Curated100Frontier10576 := by
  rintro ⟨X, _, _, _, h⟩
  have : LocallyCompactSpace X := locallyCompact_of_pSpace
  exact h inferInstance

end TopologyByExample.OpenProblems.Resolved.CoreCompactRefutations
