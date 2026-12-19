/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitCoverBounds
import all TopologyByExample.Theorems.OrbitCoverBounds
import all TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
import Mathlib.Tactic.TypeStar

/-!
# Local π-bases and closed discrete sets

In a ccc space of countable π-character, use only the local π-bases at
the points of a proposed large closed discrete set. Taking closures of
countable unions gives enough sets for Jones's counting argument and
its countably paracompact version.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.PiExtent

variable {X : Type*} [TopologicalSpace X] [CountablePiCharacter X]

private theorem codes
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) {D : Set X} (hD : #D ≤ 𝔠) :
    ∃ A : Set (Set X), #A ≤ 𝔠 ∧
      ∀ G : Set X, IsOpen G → ∃ T ∈ A, D ∩ G ⊆ T ∧ T ⊆ closure G := by
  choose B hb hc using fun d : D ↦ CountablePiCharacter.out d.val
  let P := ⋃ d, B d
  have hp : #P ≤ 𝔠 := PiBounds.union_size hD B fun d ↦
    (le_aleph0_iff_set_countable.mpr (hc d)).trans aleph0_le_continuum
  let T (c : {s : Set P // #s ≤ ℵ₀}) := closure (⋃ b ∈ c.val, b.val)
  refine ⟨range T, mk_range_le.trans (smallCodes hp), fun G hG ↦ ?_⟩
  let U := {b ∈ P | b ⊆ G}
  have hu (b) (h : b ∈ U) : IsOpen b := by
    obtain ⟨d, hd⟩ := mem_iUnion.mp h.1
    exact ((hb d).1 b hd).1
  obtain ⟨C, hC, hcount, hdense⟩ :=
    CompactHausdorff.ccc_exists_countable_dense_subfamily_b9 hccc hu
  have he : closure (⋃₀ C) ∈ range T := by
    let c : Set P := Subtype.val ⁻¹' C
    refine ⟨⟨c, le_aleph0_iff_set_countable.mpr (hcount.preimage Subtype.val_injective)⟩, ?_⟩
    refine congrArg closure (Set.ext fun x ↦ ?_)
    constructor
    · intro h
      obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp h
      exact mem_sUnion.mpr ⟨b.val, hb, hxb⟩
    · intro h
      obtain ⟨b, hb, hxb⟩ := mem_sUnion.mp h
      exact mem_iUnion₂.mpr ⟨⟨b, (hC hb).1⟩, hb, hxb⟩
  refine ⟨_, he, ?_, closure_mono (sUnion_subset fun b h ↦ (hC h).2)⟩
  intro x hx
  let d : D := ⟨x, hx.1⟩
  have h : x ∈ closure (⋃₀ U) := by
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨b, h, hs⟩ := (hb d).2 _ (hv.inter hG) ⟨hxv, hx.2⟩
    obtain ⟨y, hy⟩ := ((hb d).1 _ h).2
    exact ⟨y, (hs hy).1, mem_sUnion.mpr
      ⟨b, ⟨mem_iUnion.mpr ⟨d, h⟩, hs.trans inter_subset_right⟩, hy⟩⟩
  exact closure_minimal hdense isClosed_closure h

/-- The countably paracompact version of the extent bound from local π-bases. -/
theorem countablyParacompact [CountablyParacompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨E, hc, hd, hE⟩
  obtain ⟨D, hs, hD⟩ := le_mk_iff_exists_subset.mp hE
  obtain ⟨A, ha, hA⟩ := codes hccc hD.le
  let Z := {a : ℕ → A // ⋂ n, (a n).val = ∅}
  have hz : #Z ≤ #D :=
    (mk_le_of_injective (Subtype.val_injective (p := fun a : ℕ → A ↦
      ⋂ n, (a n).val = ∅))).trans ((PiBounds.seq_size ha).trans hD.ge)
  obtain ⟨d⟩ := (Cardinal.le_def _ _).mp hz
  let F (n : ℕ) := {x : X | ∃ a : Z, (d a).val = x ∧ ∀ k < n, x ∈ (a.val k).val}
  have hf (n) : F n ⊆ D := by
    rintro _ ⟨a, rfl, -⟩
    exact (d a).property
  have hclosed (n) : IsClosed (F n) :=
    isClosed_of_subset_discrete_closed ((hf n).trans hs) hd hc
  have hanti : Antitone F := by
    rintro i j hij x ⟨a, h, he⟩
    exact ⟨a, h, fun k hk ↦ he k (hk.trans_le hij)⟩
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨a, ha, -⟩ := mem_iInter.mp hx 0
    apply eq_empty_iff_forall_notMem.mp a.property x
    refine mem_iInter.mpr fun k ↦ ?_
    obtain ⟨b, h, hb⟩ := mem_iInter.mp hx (k + 1)
    obtain rfl := d.injective (Subtype.ext (h.trans ha.symm))
    exact hb k (Nat.lt_succ_self k)
  obtain ⟨G, hg, hfg, -, hge⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hclosed hanti he
  choose T ht hm hsub using fun n ↦ hA (G n) (hg n)
  have hta : ⋂ n, T n = ∅ := eq_empty_of_subset_empty ((iInter_mono hsub).trans hge.subset)
  let b : Z := ⟨fun n ↦ ⟨T n, ht n⟩, hta⟩
  apply eq_empty_iff_forall_notMem.mp hta (d b).val
  apply mem_iInter.mpr
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih => exact hm n ⟨(d b).property, hfg n ⟨b, rfl, ih⟩⟩

/-- The normal version of the extent bound from local π-bases. -/
theorem normal [NormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨E, hc, hd, hE⟩
  obtain ⟨D, hs, hD⟩ := le_mk_iff_exists_subset.mp hE
  obtain ⟨A, ha, hA⟩ := codes hccc hD.le
  have closed (s : Set D) : IsClosed (Subtype.val '' s : Set X) :=
    isClosed_of_subset_discrete_closed (image_subset_iff.mpr fun d _ ↦ hs d.property) hd hc
  have surj : Function.Surjective (fun T : A ↦ (Subtype.val ⁻¹' T.val : Set D)) := by
    intro s
    have hdisj : Disjoint (Subtype.val '' s) (Subtype.val '' sᶜ : Set X) :=
      disjoint_compl_right.image Subtype.val_injective.injOn (subset_univ _) (subset_univ _)
    obtain ⟨U, ho, hsu, hut⟩ := normal_exists_closure_subset (closed s)
      (closed sᶜ).isOpen_compl (disjoint_left.mp hdisj)
    obtain ⟨T, ht, hm, hsub⟩ := hA U ho
    refine ⟨⟨T, ht⟩, Set.ext fun d ↦ ⟨fun h ↦ ?_,
      fun h ↦ hm ⟨d.property, hsu (mem_image_of_mem _ h)⟩⟩⟩
    by_contra hn
    exact hut (hsub h) (mem_image_of_mem _ hn)
  have h := (mk_le_of_surjective surj).trans (ha.trans hD.ge)
  rw [mk_set] at h
  exact (Cardinal.cantor #D).not_ge h

end TopologyByExample.PiExtent
