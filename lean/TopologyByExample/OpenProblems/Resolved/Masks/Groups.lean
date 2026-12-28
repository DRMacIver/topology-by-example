/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.Masks.Characters

/-!
# Countable Boolean groups separating selection properties under CH

Take the graph of the characters over the subgroup of finitely supported
vectors. Depending on the selection task this gives a Fréchet group failing
α₃ or a precompact α₂ group failing the Ramsey property. The coordinate
vectors arranged in rows witness both failures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.Masks

open RowForms

private def direct (χ : Family) : AddSubgroup P where
  carrier := {p | {i | p.1 i ≠ 0}.Finite ∧ ∀ α, p.2 α = χ α p.1}
  zero_mem' := by simp
  add_mem' := by
    rintro x y ⟨hx, ha⟩ ⟨hy, hb⟩
    refine ⟨(hx.union hy).subset ?_, fun α ↦ by simp [ha, hb]⟩
    intro i hi
    by_contra h
    have he : x.1 i = 0 := not_ne_iff.mp fun h' ↦ h (Or.inl h')
    have hf : y.1 i = 0 := not_ne_iff.mp fun h' ↦ h (Or.inr h')
    exact hi (by simp [he, hf])
  neg_mem' := by
    rintro x ⟨hx, ha⟩
    exact ⟨by simpa using hx, fun α ↦ by simp [ha]⟩

variable {χ : Family} {m : Task}

private theorem countable (χ : Family) : Countable (direct χ) := by
  classical
  refine Function.Injective.countable (f := fun a : direct χ ↦ a.property.1.toFinset) ?_
  intro a b he
  have h : a.val.1 = b.val.1 := by
    funext i
    have hiff : a.val.1 i ≠ 0 ↔ b.val.1 i ≠ 0 := by simpa using Finset.ext_iff.mp he i
    exact (show ∀ x y : F, (x ≠ 0 ↔ y ≠ 0) → x = y by decide) _ _ hiff
  exact Subtype.ext (Prod.ext h (funext fun α ↦ by rw [a.property.2, b.property.2, h]))

private theorem precompact (χ : Family) : IsPrecompactGroup (Multiplicative (direct χ)) := by
  classical
  refine ⟨inferInstance, fun U hu he ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ _ _).mp
    (show U ∈ 𝓝 (0 : direct χ) from hu.mem_nhds he)
  let B (g : direct χ) := {p : P | p - g.val ∈ interior V}
  have ho (g : direct χ) : IsOpen (B g) :=
    isOpen_interior.preimage (continuous_id.sub continuous_const)
  have hc : closure (direct χ : Set P) ⊆ ⋃ g, B g := by
    intro x hx
    have hm : IsOpen {p : P | x - p ∈ interior V} :=
      isOpen_interior.preimage (continuous_const.sub continuous_id)
    obtain ⟨p, hp, hg⟩ := mem_closure_iff.mp hx _ hm (by
      change x - x ∈ interior V
      rw [sub_self]
      exact mem_interior_iff_mem_nhds.mpr hv)
    exact mem_iUnion.mpr ⟨⟨p, hg⟩, hp⟩
  obtain ⟨s, hf⟩ := isClosed_closure.isCompact.elim_finite_subcover B ho hc
  refine ⟨s, eq_univ_of_forall fun x ↦ ?_⟩
  let y : direct χ := x.toAdd
  obtain ⟨g, hg, hb⟩ := mem_iUnion₂.mp (hf (subset_closure y.property))
  refine mem_iUnion₂.mpr ⟨g, hg, y - g, hs (show y.val - g.val ∈ V from
    interior_subset hb), ?_⟩
  change g + (y - g) = y
  exact add_sub_cancel _ _

private def spike (χ : Family) (r k : ℕ) : direct χ :=
  ⟨liftPoint χ (unit r k), (finite_singleton (r, k)).subset fun i hi ↦
    by_contra fun h ↦ hi (Pi.single_eq_of_ne (show i ≠ (r, k) from h) _), fun _ ↦ rfl⟩

private theorem spike_inj (χ : Family) : Function.Injective (Function.uncurry (spike χ)) := by
  intro i j he
  by_contra h
  have hv := congrArg (fun x : direct χ ↦ x.val.1 i) he
  change unit i.1 i.2 i = unit j.1 j.2 i at hv
  rw [unit, unit, Pi.single_eq_same, Pi.single_eq_of_ne h] at hv
  exact (show (1 : F) ≠ 0 by decide) hv

private theorem spike_null (h : Solution m χ) (r : ℕ) :
    Tendsto (spike χ r) atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds (unit_null r)
    (tendsto_pi_nhds.mpr fun α ↦ ?_))
  exact tendsto_const_nhds.congr' ((h.rows α r).mono fun _ he ↦ he.symm)

private theorem choose_rows (h : Solution m χ) (x : direct χ) (s : ℕ → ℕ → direct χ)
    (ha : m.admits s) (hs : ∀ n, x ∈ closure (range (s n))) :
    ∃ t : ℕ → direct χ, (∀ n, t n ∈ range (s n)) ∧ Tendsto t atTop (𝓝 x) := by
  let a (n k : ℕ) := (s n k).val.1 - x.val.1
  have ha' : m.admits a := fun he n ↦ by unfold a; rw [ha he n]
  have he (n k : ℕ) : liftPoint χ (a n k) = (s n k).val - x.val := by
    refine Prod.ext rfl (funext fun α ↦ ?_)
    change χ α ((s n k).val.1 - x.val.1) = (s n k).val.2 α - x.val.2 α
    rw [map_sub, (s n k).property.2, x.property.2]
  let v (y : direct χ) := y.val - x.val
  have hv : Continuous v := continuous_subtypeVal.sub continuous_const
  obtain ⟨z, hz, ht⟩ := h.chooses a ha' fun n ↦ by
    have hu := image_closure_subset_closure_image hv (mem_image_of_mem _ (hs n))
    rw [← range_comp, show v x = 0 from sub_self _] at hu
    rw [show liftPoint χ ∘ a n = v ∘ s n from funext (he n)]
    exact hu
  choose k hk using hz
  refine ⟨fun n ↦ s n (k n), fun n ↦ mem_range_self _, tendsto_subtype_rng.mpr ?_⟩
  have ht' := ht.add_const x.val
  rw [zero_add] at ht'
  exact ht'.congr fun n ↦ by rw [Function.comp_apply, ← hk, he, sub_add_cancel]

private theorem frechet (h : Solution .frechet χ) : FrechetUrysohnSpace (direct χ) := by
  have := countable χ
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨a, rfl⟩ := (to_countable A).exists_eq_range (closure_nonempty_iff.mp ⟨x, hx⟩)
  obtain ⟨t, ht, he⟩ := choose_rows h x (fun _ ↦ a) (fun _ _ ↦ rfl) (fun _ ↦ hx)
  exact ⟨t, ht, he⟩

private theorem alpha_two (h : Solution .alphaTwo χ) : IsAlpha2Space (direct χ) := by
  intro x s hs
  have aux (n k : ℕ) : ∃ j ≥ k, s n j ≠ x := by
    by_contra! h
    refine (hs n).2 (((finite_Iio k).image (s n)).insert x |>.subset ?_)
    rintro _ ⟨j, rfl⟩
    rcases lt_or_ge j k with h' | h'
    · exact Or.inr (mem_image_of_mem _ h')
    exact Or.inl (h j h')
  choose j hj he using aux
  let a (n k : ℕ) := s n.unpair.1 (j n.unpair.1 k)
  have hx (n : ℕ) : x ∈ closure (range (a n)) := by
    have ht : Tendsto (a n) atTop (𝓝 x) :=
      (hs n.unpair.1).1.comp (tendsto_atTop_mono (hj _) tendsto_id)
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun k ↦ mem_range_self k)
  obtain ⟨t, ht, hv⟩ := choose_rows h x a (by intro e; cases e) hx
  refine ⟨t, hv, fun r hf ↦ ?_⟩
  have hu := (hf.subset (sdiff_subset (s := range (s r) ∩ range t) (t := {x}))).isClosed
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hv.eventually
    (hu.isOpen_compl.mem_nhds (show x ∉ _ from fun h ↦ h.2 rfl)))
  obtain ⟨k, hk⟩ := ht (Nat.pair r n)
  simp only [a, Nat.unpair_pair] at hk
  exact hn _ (Nat.right_le_pair r n) ⟨⟨⟨_, hk⟩, mem_range_self _⟩, fun h ↦ he _ k (hk.trans h)⟩

private theorem fails_three (h : Solution .frechet χ) :
    ¬ ∀ (x : direct χ) (s : ℕ → ℕ → direct χ),
      (∀ k, Tendsto (s k) atTop (𝓝 x) ∧ (range (s k)).Infinite) →
      ∃ t : ℕ → direct χ, Tendsto t atTop (𝓝 x) ∧
        {k : ℕ | (range t ∩ range (s k)).Infinite}.Infinite := by
  intro ha
  obtain ⟨t, ht, hi⟩ := ha 0 (spike χ) fun r ↦ ⟨spike_null h r,
    infinite_range_of_injective fun j k he ↦ congrArg Prod.snd
      (spike_inj χ (a₁ := (r, j)) (a₂ := (r, k)) he)⟩
  let S := {i : I | spike χ i.1 i.2 ∈ range t}
  have hs : fewRows.small S := by
    refine h.detects S fun α ↦ ?_
    have hz := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp ht).snd_nhds α
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hz.eventually
      ((isOpen_discrete ({0} : Set F)).mem_nhds rfl))
    refine (((finite_Iio n).image t).preimage (spike_inj χ).injOn).subset ?_
    rintro i ⟨⟨k, he⟩, hk⟩
    refine ⟨k, show k < n from lt_of_not_ge fun h' ↦ hk ?_, he⟩
    have ht' : (t k).val.2 α = 0 := hn k h'
    rw [he] at ht'
    exact ht'
  obtain ⟨n, hn⟩ := hs
  refine hi ((finite_Iio n).subset fun r hr ↦ show r < n from lt_of_not_ge fun hnr ↦ hr ?_)
  refine ((hn r hnr).image (spike χ r)).subset ?_
  rintro _ ⟨ht, k, rfl⟩
  exact ⟨k, ht, rfl⟩

private theorem fails_ramsey (h : Solution .alphaTwo χ) :
    ¬ HasRamseyProperty (direct χ) := by
  intro ha
  obtain ⟨B, hb, he⟩ := ha 0 (spike χ) (fun _ ↦ 0) (spike_null h) tendsto_const_nhds
  let S := {i : I | i.1 ∈ B ∧ i.2 ∈ B ∧ i.1 < i.2}
  have hs : boundedColumns.small S := by
    refine h.detects S fun α ↦ ?_
    have hc : Continuous (fun p : direct χ ↦ p.val.2 α) :=
      (continuous_apply α).comp (continuous_snd.comp continuous_subtypeVal)
    obtain ⟨k, hk⟩ := he {p | p.val.2 α = 0}
      (((isOpen_discrete ({0} : Set F)).preimage hc).mem_nhds rfl)
    have hf (r : ℕ) : {i : I | i.1 = r ∧ χ α (unit i.1 i.2) ≠ 0}.Finite := by
      obtain ⟨m, hm⟩ := eventually_atTop.mp (h.rows α r)
      refine ((finite_Iio m).image (fun j ↦ (r, j))).subset ?_
      rintro ⟨i, j⟩ ⟨(rfl : i = r), h⟩
      exact ⟨j, lt_of_not_ge fun hj ↦ h (hm _ hj), rfl⟩
    refine ((finite_Iic k).biUnion fun r _ ↦ hf r).subset ?_
    rintro i ⟨⟨hi, hj, hlt⟩, hn⟩
    exact mem_iUnion₂.mpr ⟨i.1, le_of_not_gt fun he ↦ hn (hk _ hi _ hj he hlt), rfl, hn⟩
  obtain ⟨d, hd⟩ := hs
  obtain ⟨s, hs, he⟩ := hb.exists_subset_card_eq (d + 1)
  obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
  obtain ⟨k, hk, hmk⟩ := (hb.sdiff (finite_Iic m)).nonempty
  obtain ⟨t, ht, hx⟩ := hd k
  have hsub : s ⊆ t := by
    intro r hr
    have hlt := (hm hr).trans_lt (lt_of_not_ge hmk)
    exact hx r hlt ⟨hs hr, hk, hlt⟩
  exact Nat.not_succ_le_self d (he.ge.trans ((Finset.card_le_card hsub).trans ht))

/-- TBE-OP-0679. Under CH a countable Fréchet Boolean group can fail α₃. -/
public theorem frechet_not_three (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings1.PearlL15FrechetGroupNotAlphaThreeZfc := by
  obtain ⟨χ, h⟩ := exists_solution .frechet hCH
  exact ⟨Multiplicative (direct χ), inferInstance, inferInstance, inferInstance, inferInstance,
    frechet h, fails_three h⟩

/-- TBE-OP-3965. A precompact α₂ group without the Ramsey property under CH. -/
public theorem bounded_not_ramsey (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ShakhmatovTotallyBoundedAlpha2GroupHasRamseyProperty := by
  obtain ⟨χ, h⟩ := exists_solution .alphaTwo hCH
  exact fun hr ↦ fails_ramsey h (hr (Multiplicative (direct χ))
    inferInstance inferInstance (precompact χ) (alpha_two h))

/-- TBE-OP-2856. The same group is a counterexample without the precompactness assumption. -/
public theorem not_ramsey (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ShakhmatovAlpha2GroupHasRamseyProperty := by
  intro h
  apply bounded_not_ramsey hCH
  intro G _ _ hg ht _ ha
  exact h G hg ht ha

end TopologyByExample.OpenProblems.Resolved.Masks
