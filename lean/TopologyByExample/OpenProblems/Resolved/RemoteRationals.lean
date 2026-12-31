/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Spaces.TinyBundle006
import Mathlib.Topology.Instances.Rat

/-!
# A countable remotely sequential space which is not sequential

We adjoin a remote point to the topological sum of countably many copies of the
rationals. We construct the point by choosing closed sets in dense open sets, with
intersections of up to n choices guaranteed to be nonempty in the nth summand.

A set without convergent injective sequences has closed nowhere dense trace on the
sum, hence the trace misses the added point even after taking its closure. The same
holds for the range of any sequence in the sum that would converge to the added
point, since such a range would be locally finite in the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.RemoteRationals

private abbrev X := ℕ × ℚ
private abbrev Obstacle := {D : Set X // IsClosed D ∧ IsNowhereDense D}

/-- A finite cutoff including the refinements of all indices below the previous cutoff. -/
private def cutoff (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 =>
    let r := cutoff f n
    max r ((Finset.range (r + 1)).sup f)

private theorem grows (f : ℕ → ℕ) : Monotone (cutoff f) :=
  monotone_nat_of_le_succ fun n ↦ by rw [cutoff]; exact le_max_left _ _

private theorem next_le (f : ℕ → ℕ) {i k : ℕ} (hi : i ≤ cutoff f k) :
    f i ≤ cutoff f (k + 1) := by
  rw [cutoff]
  exact le_max_of_le_right (Finset.le_sup (f := f) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)))

private def piece (B : ℕ → Set ℚ) (f : ℕ → ℕ) (n : ℕ) : Set ℚ :=
  ⋃ i ∈ Finset.range (cutoff f n + 1), closure (B (f i))

/-- Add the member with largest previous cutoff last. It can refine the common basic
open set supplied by the induction hypothesis for the remaining members. -/
private theorem linked (B : ℕ → Set ℚ) (f : Obstacle → ℕ → ℕ)
    (hf : ∀ d i, closure (B (f d i)) ⊆ B i) (n k : ℕ)
    (s : Finset Obstacle) (hs : s.card = k) (hkn : k ≤ n) :
    ∃ i, (i = 0 ∨ ∃ d ∈ s, i ≤ cutoff (f d) k) ∧ ∀ d ∈ s, B i ⊆ piece B (f d) n := by
  classical
  induction k generalizing s with
  | zero =>
    rw [Finset.card_eq_zero.mp hs]
    exact ⟨0, Or.inl rfl, by simp⟩
  | succ k ih =>
    obtain ⟨d, hd, hmax⟩ := s.exists_max_image (fun a ↦ cutoff (f a) k)
      (Finset.card_pos.mp (by omega))
    obtain ⟨i, hi, hb⟩ := ih (s.erase d) (by rw [Finset.card_erase_of_mem hd, hs]; rfl)
      (by omega)
    have hik : i ≤ cutoff (f d) k := by
      rcases hi with rfl | ⟨e, he, he'⟩
      · exact Nat.zero_le _
      · exact he'.trans (hmax e (Finset.mem_of_mem_erase he))
    refine ⟨f d i, Or.inr ⟨d, hd, next_le _ hik⟩, ?_⟩
    intro e he
    by_cases hed : e = d
    · subst e
      have hin := hik.trans (grows (f d) (show k ≤ n by omega))
      exact subset_iUnion₂_of_subset i (Finset.mem_range.mpr (Nat.lt_succ_of_le hin))
        subset_closure
    · exact subset_closure.trans ((hf d i).trans (hb e (Finset.mem_erase.mpr ⟨hed, he⟩)))

private theorem remote :
    ∃ p : StoneCech X, ∀ D : Set X, IsClosed D → IsNowhereDense D →
      p ∉ closure (stoneCechUnit '' D) := by
  obtain ⟨b, hc, h0, hb⟩ := exists_countable_basis ℚ
  obtain ⟨U, hU, _⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : ℚ)) isOpen_univ
  obtain ⟨B, rfl⟩ := hc.exists_eq_range ⟨U, hU⟩
  have hB (i : ℕ) : (B i).Nonempty :=
    ne_empty_iff_nonempty.mp fun he ↦ h0 ⟨i, he⟩
  have refines (d : Obstacle) (n i : ℕ) :
      ∃ j, closure (B j) ⊆ B i ∧ ∀ q ∈ closure (B j), (n, q) ∉ d.val := by
    obtain ⟨ho, hd⟩ := isClosed_isNowhereDense_iff_compl.mp d.property
    have hi := hb.isOpen (mem_range_self i)
    obtain ⟨⟨m, q⟩, ⟨hm, hq⟩, hq'⟩ := dense_iff_inter_open.mp hd _
      ((isOpen_discrete ({n} : Set ℕ)).prod hi) ((singleton_nonempty n).prod (hB i))
    change m = n at hm
    subst m
    have ht := ho.preimage (continuous_const.prodMk continuous_id :
      Continuous (fun y : ℚ ↦ (n, y)))
    obtain ⟨_, ⟨j, rfl⟩, _, hj⟩ := hb.exists_closure_subset
      ((hi.inter ht).mem_nhds (show q ∈ _ from ⟨hq, hq'⟩))
    exact ⟨j, fun _ hx ↦ (hj hx).1, fun _ hx ↦ (hj hx).2⟩
  choose f hf hg using refines
  let F (d : Obstacle) : Set X := {x | x.2 ∈ piece B (f d x.1) x.1}
  have hF (d : Obstacle) : IsClosed (F d) := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)
    rintro ⟨n, q⟩ hq
    have hclosed : IsClosed (piece B (f d n) n) :=
      isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
    refine ⟨{n} ×ˢ (piece B (f d n) n)ᶜ, ?_,
      (isOpen_discrete _).prod hclosed.isOpen_compl, rfl, hq⟩
    rintro ⟨m, r⟩ ⟨hm, hr⟩
    change m = n at hm
    subst m
    exact hr
  have hdis (d : Obstacle) : Disjoint (F d) d.val := by
    refine disjoint_left.mpr ?_
    rintro ⟨n, q⟩ hq
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (show q ∈ piece B (f d n) n from hq)
    exact hg d n i q hi
  let K (d : Obstacle) := closure (stoneCechUnit '' F d)
  have meets (s : Finset Obstacle) : (univ ∩ ⋂ d ∈ s, K d).Nonempty := by
    obtain ⟨i, _, hi⟩ := linked B (fun d ↦ f d s.card) (fun d ↦ hf d s.card)
      s.card s.card s rfl le_rfl
    obtain ⟨q, hq⟩ := hB i
    refine ⟨stoneCechUnit (s.card, q), trivial, mem_iInter₂.mpr fun d hd ↦ ?_⟩
    exact subset_closure (mem_image_of_mem _ (show (s.card, q) ∈ F d from hi d hd hq))
  obtain ⟨p, _, hp⟩ := isCompact_univ.inter_iInter_nonempty K (fun _ ↦ isClosed_closure) meets
  refine ⟨p, fun D hD hn ↦ ?_⟩
  let d : Obstacle := ⟨D, hD, hn⟩
  exact disjoint_left.mp (disjoint_stoneCech_hulls (hF d) hD (hdis d))
    (mem_iInter.mp hp d)


private theorem select_indices {u v : ℕ → X} (hv : Injective v)
    (hs : ∀ i, v i ∈ range u) :
    ∃ g : ℕ → ℕ, Tendsto g atTop atTop ∧ u ∘ g = v := by
  choose g hg using hs
  have he : u ∘ g = v := funext hg
  exact ⟨g, (show Injective g from fun i j hij ↦
    hv ((hg i).symm.trans ((congrArg u hij).trans (hg j)))).nat_tendsto_atTop, he⟩

private theorem thin {S : Set X}
    (h : ∀ v : ℕ → X, Injective v → (∀ n, v n ∈ S) → ∀ x, ¬ Tendsto v atTop (𝓝 x)) :
    IsClosed S ∧ IsNowhereDense S := by
  have hd (x : X) : x ∉ closure (S \ {x}) := by
    intro hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
    have hi : (range u).Infinite := by
      intro hf
      obtain ⟨i, hi⟩ := hf.isClosed.mem_of_tendsto ht
        (Eventually.of_forall fun i ↦ mem_range_self i)
      exact (hu i).2 hi
    let e := Set.Infinite.natEmbedding (range u) hi
    let v := Subtype.val ∘ e
    obtain ⟨g, hg, he⟩ := select_indices (v := v) (Subtype.val_injective.comp e.injective)
      (fun i ↦ (e i).property)
    refine h v (Subtype.val_injective.comp e.injective) ?_ x (he ▸ ht.comp hg)
    rw [← he]
    exact fun n ↦ (hu (g n)).1
  have hc : IsClosed S := by
    apply isClosed_of_closure_subset
    intro x hx
    by_contra hn
    apply hd x
    apply closure_mono _ hx
    intro y hy
    exact ⟨hy, fun he ↦ hn ((show y = x from he) ▸ hy)⟩
  refine ⟨hc, hc.isNowhereDense_iff.mpr (eq_empty_iff_forall_notMem.mpr ?_)⟩
  intro x hx
  have hopen : IsOpen ({x} : Set X) := by
    have he : {x} = interior S ∩ (closure (S \ {x}))ᶜ := by
      refine Subset.antisymm (singleton_subset_iff.mpr ⟨hx, hd x⟩) ?_
      exact fun y hy ↦ by
        by_contra hne
        exact hy.2 (subset_closure ⟨interior_subset hy.1, hne⟩)
    rw [he]
    exact isOpen_interior.inter isClosed_closure.isOpen_compl
  have hq : IsOpen ({x.2} : Set ℚ) := by simpa using isOpenMap_snd _ hopen
  exact (singleton_nonempty x.2).ne_empty (hq.interior_eq.symm.trans (interior_singleton x.2))

open QagtPartQ3

/-- A single remote point added to the sum of rational lines gives TBE-OP-1289. -/
public theorem op1289 : HrusakShibakovCountableRemotelySeqNonSeqSpaceZfc := by
  obtain ⟨p, hp⟩ := remote
  let j : X → StoneCech X := stoneCechUnit
  have hj : IsEmbedding j := isEmbedding_stoneCechUnit
  have hne (x : X) : j x ≠ p := by
    have hs : IsClosed ({x} : Set X) ∧ IsNowhereDense ({x} : Set X) := by
      apply thin
      intro v hv hm
      exact (zero_ne_one (hv ((show v 0 = x from hm 0).trans
        (show v 1 = x from hm 1).symm))).elim
    intro he
    exact hp {x} hs.1 hs.2 (subset_closure ⟨x, rfl, he⟩)
  let Y := insert p (range j)
  let e : X → Y := fun x ↦ ⟨j x, Or.inr (mem_range_self x)⟩
  let a : Y := ⟨p, Or.inl rfl⟩
  have he : Continuous e := hj.continuous.subtype_mk _
  have hei : Injective e := fun _ _ h ↦ hj.injective (congrArg Subtype.val h)
  have split (y : Y) : y = a ∨ ∃ x, e x = y := by
    rcases y.property with hy | ⟨x, hx⟩
    · exact Or.inl (Subtype.ext hy)
    · exact Or.inr ⟨x, Subtype.ext hx⟩
  have image (S : Set X) : Subtype.val '' (e '' S) = j '' S := image_image _ _ _
  refine ⟨Y, inferInstance, ((countable_range j).insert p).to_subtype,
    inferInstance, inferInstance, ?_, ?_⟩
  · intro A hA
    by_contra hn
    let S := e ⁻¹' A
    have hs : IsClosed S ∧ IsNowhereDense S := by
      apply thin
      intro v hv hm x ht
      exact hn ⟨e ∘ v, e x, hei.comp hv, hm, (he.tendsto _).comp ht⟩
    have hc : IsClosed (e '' S) := by
      apply isClosed_of_closure_subset
      intro y hy
      rw [closure_subtype, image] at hy
      rcases split y with rfl | ⟨x, rfl⟩
      · exact (hp S hs.1 hs.2 hy).elim
      · apply mem_image_of_mem
        rw [← hs.1.closure_eq, hj.closure_eq_preimage_closure_image]
        exact hy
    apply hA
    have ha : A = e '' S ∪ A ∩ {a} := by
      refine Subset.antisymm (fun y hy ↦ ?_)
        (union_subset (image_preimage_subset _ _) inter_subset_left)
      rcases split y with h | ⟨x, rfl⟩
      · exact Or.inr ⟨hy, h⟩
      · exact Or.inl ⟨x, hy, rfl⟩
    rw [ha]
    exact hc.union ((finite_singleton a).subset inter_subset_right).isClosed
  · intro hseq
    have hs : IsSeqClosed (range e) := by
      intro v y hv ht
      rcases split y with rfl | hy
      · choose u hu using hv
        have hu' : Tendsto (j ∘ u) atTop (𝓝 p) := by
          have hv' : e ∘ u = v := funext hu
          rw [← hv'] at ht
          exact (continuous_subtypeVal.tendsto a).comp ht
        have hr : IsClosed (range u) ∧ IsNowhereDense (range u) := by
          apply thin
          intro w hw hm x htx
          obtain ⟨g, hg, hgw⟩ := select_indices hw hm
          apply hne x
          have hw' : Tendsto (j ∘ w) atTop (𝓝 p) := by
            rw [← hgw]
            exact hu'.comp hg
          exact tendsto_nhds_unique ((hj.continuous.tendsto x).comp htx) hw'
        exact (hp _ hr.1 hr.2 (mem_closure_of_tendsto hu'
          (Eventually.of_forall fun n ↦ mem_image_of_mem j (mem_range_self n)))).elim
      · exact hy
    have ha : a ∈ closure (range e) := by
      rw [closure_subtype, ← Set.range_comp]
      exact denseRange_stoneCechUnit p
    obtain ⟨x, hx⟩ := hs.isClosed.closure_subset ha
    exact hne x (congrArg Subtype.val hx)

end TopologyByExample.OpenProblems.Resolved.RemoteRationals
