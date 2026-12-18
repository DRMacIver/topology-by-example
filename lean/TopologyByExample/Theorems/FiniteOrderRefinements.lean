/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle023

/-!
# Paracompactness from refinements of finite order at each point

We combine the finite-order induction in the Michael–Nagami argument and the
discrete strata used in the shrinking theorem (both in `LeafBundle023`).
The point of the induction is that a point of infinite order can still be
separated from the current layer using only finitely many open sets.
Countable paracompactness then combines the layers without any regularity assumption.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.FiniteOrderRefinements

variable {X : Type*} [TopologicalSpace X]

/-- In a countably paracompact space, a countable union of locally finite open
families covering the space admits a locally finite open refinement. -/
public theorem combine [CountablyParacompactSpace X] {ι : Type*} [Countable ι]
    (V : ι → Set (Set X)) (ho : ∀ i, ∀ v ∈ V i, IsOpen v)
    (hc : ∀ x, ∃ i, x ∈ ⋃₀ V i)
    (hf : ∀ i, LocallyFinite (fun v : V i => (v : Set X))) :
    ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧
      LocallyFinite (fun w : W => (w : Set X)) ∧ ∀ w ∈ W, ∃ i, ∃ v ∈ V i, w ⊆ v := by
  classical
  let B (i : ι) := ⋃₀ V i
  obtain ⟨A, hao, hac, haf, hr⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range B) (countable_range B)
    (forall_mem_range.mpr fun i => isOpen_sUnion (ho i))
    (by rw [sUnion_range]; exact iUnion_eq_univ_iff.mpr hc)
  have hn : ∀ a : A, ∃ i, a.val ⊆ B i := by
    intro a
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hr a a.property
    exact ⟨i, hi⟩
  choose n hn using hn
  let W : Set (Set X) := ⋃ a : A, (fun v => a.val ∩ v) '' V (n a)
  refine ⟨W, ?_, ?_, locallyFinite_subtype_iff.mpr ?_, ?_⟩
  · intro w hw
    obtain ⟨a, v, hv, rfl⟩ := mem_iUnion.mp hw
    exact (hao a a.property).inter (ho _ _ hv)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨a, ha, hxa⟩ := Refinements.member hac x
    obtain ⟨v, hv, hxv⟩ := hn ⟨a, ha⟩ hxa
    exact ⟨a ∩ v, mem_iUnion.mpr ⟨⟨a, ha⟩, v, hv, rfl⟩, hxa, hxv⟩
  · intro x
    obtain ⟨N, hN, hA⟩ := haf x
    choose M hM hfin using fun i => locallyFinite_subtype_iff.mp (hf i) x
    let T := {a : A | (a.val ∩ N).Nonempty}
    refine ⟨N ∩ ⋂ a ∈ T, M (n a),
      inter_mem hN ((biInter_mem hA).mpr fun a _ => hM (n a)), ?_⟩
    refine (hA.biUnion fun a _ => (hfin (n a)).image (fun v => a.val ∩ v)).subset ?_
    rintro w ⟨hw, y, hyw, hyN, hyM⟩
    obtain ⟨a, v, hv, rfl⟩ := mem_iUnion.mp hw
    have ha : a ∈ T := ⟨y, hyw.1, hyN⟩
    exact mem_iUnion₂.mpr ⟨a, ha, v, ⟨hv, y, hyw.2, mem_iInter₂.mp hyM a ha⟩, rfl⟩
  · intro w hw
    obtain ⟨a, v, hv, rfl⟩ := mem_iUnion.mp hw
    exact ⟨n a, v, hv, inter_subset_right⟩

/-- For a single open cover, cover the points of order at most `n` by a locally finite
open refinement. No global point-finiteness assumption is needed. -/
public theorem bounded [CollectionwiseNormalSpace X] (V : Set (Set X))
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ) (n : ℕ) :
    ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w) ∧ LocallyFinite (fun w : W => (w : Set X)) ∧
      (∀ w ∈ W, ∃ v ∈ V, w ⊆ v) ∧
      ∀ x, {v ∈ V | x ∈ v}.Finite → {v ∈ V | x ∈ v}.ncard ≤ n → x ∈ ⋃₀ W := by
  classical
  let M (x : X) := {v ∈ V | x ∈ v}
  induction n with
  | zero =>
    refine ⟨∅, by simp, locallyFinite_of_finite _, by simp, fun x hf hn => ?_⟩
    obtain ⟨v, hv, hxv⟩ := Refinements.member hc x
    exact ((ncard_pos hf).mpr ⟨v, hv, hxv⟩ |>.not_ge hn).elim
  | succ n ih =>
    obtain ⟨W, hw, hl, hr, hcov⟩ := ih
    let I := {s : Set (Set X) // s ⊆ V ∧ s.Finite ∧ s.ncard = n + 1}
    let F (s : I) := {x | x ∉ ⋃₀ W ∧ M x ⊆ s.val}
    have large (x : X) (hx : x ∉ ⋃₀ W) :
        ∃ t ⊆ M x, t.Finite ∧ n + 1 ≤ t.ncard := by
      rcases (M x).finite_or_infinite with hf | hi
      · exact ⟨_, subset_rfl, hf, Nat.succ_le_of_lt (lt_of_not_ge fun h => hx (hcov x hf h))⟩
      obtain ⟨t, ht, hf, he⟩ := hi.exists_subset_ncard_eq (n + 1)
      exact ⟨t, ht, hf, he.ge⟩
    have hclosed (s : I) : IsClosed (F s) := by
      have he : F s = (⋃₀ W)ᶜ ∩ ⋂ v ∈ V \ s.val, vᶜ := by
        ext x
        simp only [F, M, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iInter]
        exact and_congr_right fun _ => ⟨fun h v hv hxv => hv.2 (h ⟨hv.1, hxv⟩),
          fun h v hv => of_not_not fun hn => h v ⟨hv.1, hn⟩ hv.2⟩
      rw [he]
      exact (isOpen_sUnion hw).isClosed_compl.inter
        (isClosed_biInter fun v h => (ho _ h.1).isClosed_compl)
    have hd : IsDiscreteFamily F := by
      intro x
      by_cases hx : x ∈ ⋃₀ W
      · exact ⟨_, isOpen_sUnion hw, hx, fun _ _ ⟨_, hy, hf⟩ _ => (hf.1 hy).elim⟩
      obtain ⟨t, ht, hf, he⟩ := large x hx
      refine ⟨⋂₀ t, hf.isOpen_sInter (fun _ h => ho _ (ht h).1),
        mem_sInter.mpr fun _ h => (ht h).2, ?_⟩
      have key (s : I) (h : ((⋂₀ t) ∩ F s).Nonempty) : t = s.val := by
        obtain ⟨y, hy, hys⟩ := h
        exact eq_of_subset_of_ncard_le
          (fun v h => hys.2 ⟨(ht h).1, mem_sInter.mp hy v h⟩)
          (s.property.2.2.le.trans he) s.property.2.1
      exact fun a b ha hb => Subtype.ext ((key a ha).symm.trans (key b hb))
    have pick (s : I) : ∃ v ∈ V, F s ⊆ v := by
      obtain ⟨v, hv⟩ := (ncard_pos s.property.2.1).mp
        (s.property.2.2.symm ▸ Nat.succ_pos n)
      refine ⟨v, s.property.1 hv, fun x hx => ?_⟩
      obtain ⟨t, ht, _, he⟩ := large x hx.1
      have eq := eq_of_subset_of_ncard_le (ht.trans hx.2)
        (s.property.2.2.le.trans he) s.property.2.1
      exact (ht (eq.symm ▸ hv)).2
    choose a ha hfa using pick
    obtain ⟨G, hg, hgv, hfg, hlf⟩ := SatD.exists_locallyFinite_expansion
      a F (fun s => ho _ (ha s)) hclosed hfa hd
    let D := Sum.elim (fun w : W => (w : Set X)) G
    refine ⟨range D, forall_mem_range.mpr (Sum.forall.mpr ⟨fun w => hw _ w.property, hg⟩),
      (hl.sumElim hlf).on_range, forall_mem_range.mpr (Sum.forall.mpr
        ⟨fun w => hr _ w.property, fun i => ⟨_, ha i, hgv i⟩⟩), ?_⟩
    intro x hf h
    by_cases hx : x ∈ ⋃₀ W
    · obtain ⟨w, hw', hxw⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inl (⟨w, hw'⟩ : W)), hxw⟩
    let s : I := ⟨M x, fun _ hv => hv.1, hf, le_antisymm h (Nat.succ_le_of_lt
      (lt_of_not_ge fun h' => hx (hcov x hf h')))⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inr s), hfg s ⟨hx, subset_rfl⟩⟩

/-- Submetacompactness suffices in place of metacompactness in the presence of
collectionwise normality. -/
public theorem paracompact [h : SubmetacompactSpace X] [CollectionwiseNormalSpace X]
    : ParacompactSpace X := by
  have : ShrinkingSpace X := PiShrink.shrinking
  have : CountablyParacompactSpace X := countably_paracompact_of_shrinking
  refine paracompactSpace_iff_sets.mpr fun U ho hc => ?_
  obtain ⟨V, hv, hf⟩ := h.refineCover U ho hc
  choose W hw hl hr hm using fun p : ℕ × ℕ =>
    bounded (V p.1) (hv p.1).isOpen (hv p.1).cover p.2
  have hcov (x : X) : ∃ p, x ∈ ⋃₀ W p := by
    obtain ⟨i, hi⟩ := hf x
    let k := {v ∈ V i | x ∈ v}.ncard
    exact ⟨(i, k), hm (i, k) x hi le_rfl⟩
  obtain ⟨A, ha, hac, haf, har⟩ := combine W hw hcov hl
  refine ⟨A, ha, hac, haf, fun a hA => ?_⟩
  obtain ⟨p, w, hp, haw⟩ := har a hA
  obtain ⟨v, hV, hwv⟩ := hr p w hp
  obtain ⟨u, hu, hvu⟩ := (hv p.1).refines _ hV
  exact ⟨u, hu, haw.trans (hwv.trans hvu)⟩

end TopologyByExample.FiniteOrderRefinements
