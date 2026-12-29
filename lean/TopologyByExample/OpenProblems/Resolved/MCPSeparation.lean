/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.MeasurableUniverse

/-!
# Monotone countable paracompactness and collectionwise Hausdorffness

We prove the lower bound of Good and Knight (*Monotonically countably paracompact, collectionwise
Hausdorff spaces and measurable cardinals*, Proc. Amer. Math. Soc. 134 (2006), 591–597). In a
Hausdorff monotonically countably paracompact space, any closed discrete set of nonmeasurable
cardinality admits pairwise disjoint open neighbourhoods. In particular a counterexample implies a
Grothendieck universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MCPSeparation

open LeastUniverse

private theorem complete {D : Type} (u : Ultrafilter D)
    (h : ∀ f : D → ℕ, ∃ n, {d | f d < n} ∈ u) :
    CountableInterFilter (u : Filter D) := by
  classical
  constructor
  intro S hs hh
  rcases S.eq_empty_or_nonempty with rfl | hn
  · rw [sInter_empty]
    exact univ_mem
  obtain ⟨A, rfl⟩ := hs.exists_eq_range hn
  rw [sInter_range]
  have pick (d : D) : ∃ n, d ∈ A n → d ∈ ⋂ i, A i := by
    by_contra! h'
    exact (h' 0).2 (mem_iInter.2 fun i ↦ (h' i).1)
  choose f hf using pick
  obtain ⟨n, hn⟩ := h f
  have ha : (⋂ i ∈ Finset.range n, A i) ∈ (u : Filter D) :=
    (biInter_mem (Finset.range n).finite_toSet).2 fun i _ ↦ hh _ (mem_range_self _)
  exact mem_of_superset (inter_mem hn ha) fun d hd ↦ hf d
    (mem_iInter₂.1 hd.2 _ (Finset.mem_range.2 hd.1))

variable {X : Type} [TopologicalSpace X] {D : Set X}

private def met (V : ℕ → D → Set X) (n : ℕ) (W : Set X) : Set D :=
  {d | (W ∩ V n d).Nonempty}

private theorem finite_met (hD : BelowMeasurable D) (V : ℕ → D → Set X)
    (hv : ∀ d, Antitone fun n ↦ V n d) (x : X)
    (hf : ∀ f : D → ℕ, ∃ n, ∃ W ∈ 𝓝 x, met V n W ⊆ {d | f d < n}) :
    ∃ n, ∃ W ∈ 𝓝 x, (met V n W).Finite := by
  classical
  by_contra! hn
  let l : Filter D :=
    { sets := {s | ∃ n, ∃ W ∈ 𝓝 x, ∃ F : Set D, F.Finite ∧ met V n W \ F ⊆ s}
      univ_sets := ⟨0, univ, univ_mem, ∅, finite_empty, subset_univ _⟩
      sets_of_superset := by
        rintro _ _ ⟨n, W, hW, F, hF, hs⟩ h
        exact ⟨n, W, hW, F, hF, hs.trans h⟩
      inter_sets := by
        rintro _ _ ⟨n, W, hW, F, hF, hs⟩ ⟨m, U, hU, G, hG, ht⟩
        refine ⟨max n m, W ∩ U, inter_mem hW hU, F ∪ G, hF.union hG, ?_⟩
        rintro d ⟨⟨y, ⟨hy, hz⟩, h⟩, hd⟩
        exact ⟨hs ⟨⟨y, hy, hv d (le_max_left _ _) h⟩, fun he ↦ hd (Or.inl he)⟩,
          ht ⟨⟨y, hz, hv d (le_max_right _ _) h⟩, fun he ↦ hd (Or.inr he)⟩⟩ }
  have : NeBot l := by
    apply neBot_iff.2
    intro he
    have hemp : (∅ : Set D) ∈ l := by rw [he]; exact mem_bot
    obtain ⟨n, W, hW, F, hF, h⟩ := hemp
    exact hn n W hW (hF.subset fun d hd ↦ by_contra fun h' ↦ h ⟨hd, h'⟩)
  let u := Ultrafilter.of l
  have hu : (u : Filter D) ≤ l := Ultrafilter.of_le l
  have hcomp : CountableInterFilter (u : Filter D) := by
    apply complete
    intro f
    obtain ⟨n, W, hw, h⟩ := hf f
    exact ⟨n, hu ⟨n, W, hw, ∅, finite_empty, sdiff_subset.trans h⟩⟩
  obtain ⟨d, hd⟩ := hD.out u hcomp
  have he : ({d} : Set D)ᶜ ∈ (u : Filter D) :=
    hu ⟨0, univ, univ_mem, {d}, finite_singleton _, fun _ h ↦ h.2⟩
  exact (Ultrafilter.compl_mem_iff_notMem.1 he) hd

private theorem neighbourhoods (hD : IsClosed D) (hd : IsDiscrete D)
    (hm : IsMonotonicallyCountablyParacompact X) :
    ∃ V : ℕ → D → Set X, (∀ n d, IsOpen (V n d) ∧ d.val ∈ V n d) ∧
      (∀ d, Antitone fun n ↦ V n d) ∧
      ∀ x : X, ∀ f : D → ℕ, ∃ n, ∃ W ∈ 𝓝 x, met V n W ⊆ {d | f d < n} := by
  classical
  obtain ⟨U, hu, hmono⟩ := hm
  have : DiscreteTopology D := hd.to_subtype
  let F (f : D → ℕ) (n : ℕ) : Set X := Subtype.val '' {d | n ≤ f d}
  have hc (f n) : IsClosed (F f n) := hD.isClosedMap_subtypeVal _ (isClosed_discrete _)
  have ha (f) : Antitone (F f) := fun _ _ h ↦ image_mono fun _ he ↦ le_trans h he
  have he (f) : (⋂ n, F f n) = ∅ := by
    refine eq_empty_of_forall_notMem fun x h ↦ ?_
    obtain ⟨d, -, rfl⟩ := mem_iInter.1 h 0
    obtain ⟨d', hd', hd''⟩ := mem_iInter.1 h (f d + 1)
    have : d' = d := Subtype.ext hd''
    subst d'
    exact (Nat.not_succ_le_self _) hd'
  let cut (d : D) (n : ℕ) (e : D) := if e = d then n else 0
  let V (n : ℕ) (d : D) := ⋂ k ∈ Finset.range (n + 1), U (F (cut d k)) k
  have hU f := hu (F f) (hc f) (ha f) (he f)
  refine ⟨V, fun n d ↦ ⟨isOpen_biInter_finset (fun k _ ↦ ((hU (cut d k)).1 k).1),
    mem_iInter₂.2 fun k _ ↦ ((hU (cut d k)).1 k).2 ⟨d, by simp [cut], rfl⟩⟩, ?_, ?_⟩
  · intro d n m h y hy
    exact mem_iInter₂.2 fun k hk ↦ mem_iInter₂.1 hy _ (Finset.mem_range.2
      ((Finset.mem_range.1 hk).trans_le (Nat.succ_le_succ h)))
  intro x f
  have hn : x ∉ ⋂ n, closure (U (F f) n) := by rw [(hU f).2]; exact notMem_empty _
  simp only [mem_iInter, not_forall] at hn
  obtain ⟨n, hn⟩ := hn
  refine ⟨n, (closure (U (F f) n))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hn, ?_⟩
  rintro d ⟨y, hy, hdy⟩
  by_contra hh
  have hsub (k) : F (cut d n) k ⊆ F f k := by
    refine image_mono fun e h ↦ ?_
    change k ≤ f e
    change k ≤ cut d n e at h
    by_cases he' : e = d
    · subst e
      exact (show k ≤ n by simpa [cut] using h).trans (not_lt.1 hh)
    exact (show k ≤ 0 by simpa [cut, he'] using h).trans (Nat.zero_le _)
  exact hy (subset_closure (hmono _ _ (hc _) (ha _) (he _) (hc _) (ha _) (he _) hsub n
    (mem_iInter₂.1 hdy n (Finset.mem_range.2 (Nat.lt_succ_self _)))))

/-- A closed discrete subspace of nonmeasurable cardinality in a Hausdorff MCP space has
a pairwise disjoint open expansion. -/
public theorem separate [T2Space X] (hm : IsMonotonicallyCountablyParacompact X)
    (hD : IsClosed D) (hd : IsDiscrete D) (hb : BelowMeasurable D) :
    ∃ U : D → Set X, (∀ d, IsOpen (U d) ∧ d.val ∈ U d) ∧
      Pairwise (fun d e ↦ Disjoint (U d) (U e)) := by
  classical
  obtain ⟨V, hv, ha, hf⟩ := neighbourhoods hD hd hm
  choose n W hw hfin using fun d : D ↦ finite_met hb V ha d.val (hf _)
  let F (d : D) := met V (n d) (W d)
  choose m hm' using fun d ↦ (((hfin d).insert d).image n).exists_le
  have hmd (d : D) : n d ≤ m d := hm' d _ (mem_image_of_mem _ (mem_insert _ _))
  have hme {d e} (h : e ∈ F d) : n e ≤ m d :=
    hm' d _ (mem_image_of_mem _ (mem_insert_of_mem _ h))
  have pair (d e : D) : ∃ A B : Set X, A ∈ 𝓝 d.val ∧ B ∈ 𝓝 e.val ∧
      (d ≠ e → Disjoint A B) := by
    by_cases he : d = e
    · exact ⟨univ, univ, univ_mem, univ_mem, fun h ↦ (h he).elim⟩
    obtain ⟨A, B, hA, hB, hAd, hBe, h⟩ := t2_separation (mt Subtype.ext he)
    exact ⟨A, B, hA.mem_nhds hAd, hB.mem_nhds hBe, fun _ ↦ h⟩
  choose A B hA hB hpair using pair
  let U (d : D) := W d ∩ V (m d) d ∩ ⋂ e ∈ F d, (A d e ∩ B e d)
  have hU (d) : U d ∈ 𝓝 d.val := inter_mem
    (inter_mem (hw d) ((hv _ _).1.mem_nhds (hv _ _).2))
    ((biInter_mem (hfin d)).2 fun e _ ↦ inter_mem (hA d e) (hB e d))
  refine ⟨fun d ↦ interior (U d), fun d ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.2
    (hU d)⟩, fun d e he ↦ Disjoint.mono interior_subset interior_subset ?_⟩
  apply disjoint_left.2
  intro x hxd hxe
  have aux {i j : D} (hi : x ∈ U i) (hj : x ∈ U j) (h : n i ≤ m j) : j ∈ F i :=
    ⟨x, hi.1.1, ha j h hj.1.2⟩
  have hde : e ∈ F d ∧ d ∈ F e := by
    rcases le_total (n d) (n e) with h | h
    · have h' := aux hxd hxe (h.trans (hmd _))
      exact ⟨h', aux hxe hxd (hme h')⟩
    have h' := aux hxe hxd (h.trans (hmd _))
    exact ⟨aux hxd hxe (hme h'), h'⟩
  exact disjoint_left.1 (hpair d e he) (mem_iInter₂.1 hxd.2 _ hde.1).1
    (mem_iInter₂.1 hxe.2 _ hde.2).2

/-- Without a Grothendieck universe no Hausdorff MCP space fails collectionwise Hausdorffness. -/
public theorem op1709 (h : ¬∃ U : ZFSet.{0}, IsUniverseIn univ U) :
    ¬ Opit2Ch57To70.GalwaySingleMeasurableCardinalNonCwhMcp := by
  rintro ⟨X, _, _, hm, hn⟩
  exact hn fun D hd he ↦ separate hm hd he (by
    by_contra hD
    exact h (MeasurableUniverse.exists_universe hD))

end TopologyByExample.OpenProblems.Resolved.MCPSeparation
