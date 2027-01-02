/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.Games

/-!
# A conditional counterexample to sequential Scott sobriety

Under CH there is a locally compact Scott dcpo which is a W-space
and is neither sober nor Baire. The whole space is irreducible.
Principal upper sets are countable and none is a G-delta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SequentialScott

open He HeDcpo

variable {X : Set HeDcpo}

theorem Selected.at_height (sel : Selected X) (t : ℚ) : ∃ x : X, x.val.ht = t := by
  obtain ⟨x, hx, _, _, h⟩ := sel.high t (Classical.arbitrary Rank)
  exact ⟨⟨x, hx⟩, h.height⟩

private theorem basic {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ s F, x.val ∈ W s F ∧ (Subtype.val ⁻¹' W s F : Set X) ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨s, F, hw, hsub⟩ := refine_nhds (hv.mem_nhds (show x.val ∈ V from hx))
  exact ⟨s, F, hw, preimage_mono hsub⟩

/-- Even simultaneous testing with countably many open neighbourhoods cannot
exclude an unrelated maximal point of the target's own height. -/
theorem Selected.escape (sel : Selected X) (x : X) (U : ℕ → Set X)
    (ho : ∀ n, IsOpen (U n)) (hx : ∀ n, x ∈ U n) :
    ∃ y : X, (∀ n, y ∈ U n) ∧ ¬SpecLE x y ∧ IsMax y ∧ x.val.ht = y.val.ht := by
  classical
  choose s F hw hs using fun n ↦ basic (ho n) (hx n)
  let D := fun n ↦ (insert x.val (F n)).image rk
  have hD (n) : (D n).Nonempty := ⟨_, Finset.mem_image_of_mem _ (Finset.mem_insert_self _ _)⟩
  obtain ⟨b, hb⟩ := later fun n ↦ (D n).max' (hD n)
  have he (n) (y) (hy : y ∈ insert x.val (F n)) : y.rk < b :=
    (Finset.le_max' _ _ (Finset.mem_image_of_mem _ hy)).trans_lt (hb n)
  obtain ⟨y, hy, a, ha, hl⟩ := sel.high x.val.ht b
  refine ⟨⟨y, hy⟩, fun n ↦ hs n ⟨(hw n).1.trans_eq hl.height.symm, ?_⟩, ?_, ?_, hl.height.symm⟩
  · intro w hw h
    obtain rfl := ((hl.cone w).mp h).resolve_right (by simp)
    exact (he n y (Finset.mem_insert_of_mem hw)).not_ge (ha.le.trans_eq hl.rank.symm)
  · intro h
    exact ((he 0 _ (Finset.mem_insert_self _ _)).trans ha).not_ge
      (hl.rank.symm.le.trans (rk_anti (spec_sub.mp h)))
  intro z hz
  have h : y = z.val := ((hl.cone _).mp hz).resolve_right (by simp)
  exact h.symm.le

theorem Selected.not_gdelta (sel : Selected X) (x : X) :
    ¬ IsGδ {y | SpecLE x y} := by
  intro hg
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hx : x ∈ ⋂ n, U n := he ▸ (show x ∈ {y | SpecLE x y} from specLE_refl _)
  obtain ⟨y, hy, h, _⟩ := sel.escape x U ho (mem_iInter.mp hx)
  exact h (show y ∈ {y | SpecLE x y} from he.symm ▸ mem_iInter.mpr hy)

/-- The obstruction persists even on the interval of predecessors of
any higher point. A fresh sibling with precisely this strict upper cone
can pass all the tests at once. -/
theorem Selected.escape_below (sel : Selected X) {x b : X}
    (hxb : SpecLE x b) (ht : x.val.ht < b.val.ht)
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hx : ∀ n, x ∈ U n) :
    ∃ y : X, SpecLE y b ∧ (∀ n, y ∈ U n) ∧ ¬SpecLE x y := by
  classical
  choose s F hw hs using fun n ↦ basic (ho n) (hx n)
  let D := fun n ↦ (insert x.val (F n)).image rk
  have hD (n) : (D n).Nonempty := ⟨_, Finset.mem_image_of_mem _ (Finset.mem_insert_self _ _)⟩
  obtain ⟨r, hr⟩ := later fun n ↦ (D n).max' (hD n)
  have he (n) (y) (hy : y ∈ insert x.val (F n)) : y.rk < r :=
    (Finset.le_max' _ _ (Finset.mem_image_of_mem _ hy)).trans_lt (hr n)
  obtain ⟨v, hv⟩ := Param.above b.val ht
  obtain ⟨y, hy, a, ha, hl⟩ := sel.cofinal v
    (fun _ h ↦ sel.upper (hv ▸ h : _ ∈ Ici b.val) b.property) r
  refine ⟨⟨y, hy⟩, spec_sub.mpr ((hl.cone _).mpr (Or.inr (hv.symm ▸ self_mem_Ici))),
    fun n ↦ hs n ⟨(hw n).1.trans_eq hl.height.symm, ?_⟩, ?_⟩
  · intro w hmem h
    rcases (hl.cone w).mp h with rfl | h'
    · exact (he n y (Finset.mem_insert_of_mem hmem)).not_ge (ha.le.trans_eq hl.rank.symm)
    exact (hw n).2 w hmem ((spec_sub.mp hxb).trans (hv ▸ h' : w ∈ Ici b.val))
  intro h
  exact ((he 0 _ (Finset.mem_insert_self _ _)).trans ha).not_ge
    (hl.rank.symm.le.trans (rk_anti (spec_sub.mp h)))

/-- Each principal ideal witnesses failure of the bounded tests. -/
theorem Selected.no_bounded_tests (sel : Selected X) (b : X) :
    ∃ x : X, SpecLE x b ∧ ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, x ∈ U n) →
      ∃ y : X, SpecLE y b ∧ (∀ n, y ∈ U n) ∧ ¬SpecLE x y := by
  obtain ⟨s, hs⟩ := exists_lt b.val.ht
  obtain ⟨v, hv⟩ := Param.above b.val hs
  obtain ⟨x, hx, a, hl⟩ := sel.label v (fun _ h ↦ sel.upper (hv ▸ h : _ ∈ Ici b.val) b.property)
  have h : SpecLE (⟨x, hx⟩ : X) b :=
    spec_sub.mpr ((hl.cone _).mpr (Or.inr (hv.symm ▸ self_mem_Ici)))
  exact ⟨_, h, sel.escape_below h (hl.height.trans_lt hs)⟩

/-- The entire sequence of height n points tends to every point. -/
theorem Selected.universal (sel : Selected X) :
    ∃ f : ℕ → X, (∀ n, (f n).val.ht = n) ∧ ∀ x : X, Tendsto f atTop (𝓝 x) := by
  choose f hf using fun n : ℕ ↦ sel.at_height n
  refine ⟨f, hf, fun x ↦ ?_⟩
  apply IsEmbedding.subtypeVal.isInducing.tendsto_nhds_iff.mpr
  intro V hv
  obtain ⟨r, F, _, hsub⟩ := refine_nhds hv
  have h (q : ℚ) : ∀ᶠ n in atTop, q < (f n).val.ht := by
    obtain ⟨i, hi⟩ := exists_nat_gt q
    filter_upwards [eventually_ge_atTop i] with n hn
    exact hi.trans_le ((Nat.cast_le.mpr hn).trans_eq (hf n).symm)
  change ∀ᶠ n in atTop, (f n).val ∈ V
  have ha (w : HeDcpo) (_ : w ∈ F) : ∀ᶠ n in atTop, ¬(f n).val ≤ w :=
    (h w.ht).mono fun _ h' hle ↦ h'.not_ge (ht_mono hle)
  filter_upwards [h r, (eventually_all_finite F.finite_toSet).mpr ha] with n hn hn'
  exact hsub ⟨hn, hn'⟩

theorem Selected.irreducible (sel : Selected X) : IsIrreducible (univ : Set X) := by
  obtain ⟨f, _, hf⟩ := sel.universal
  refine ⟨⟨f 0, trivial⟩, ?_⟩
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨n, hn, hn'⟩ := (((hf x).eventually (hu.eventually_mem hx)).and
    ((hf y).eventually (hv.eventually_mem hy))).exists
  exact ⟨f n, trivial, hn, hn'⟩

theorem Selected.not_sober (sel : Selected X) : ¬ SoberSpace X := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober sel.irreducible isClosed_univ
  obtain ⟨t, ht⟩ := exists_gt x.val.ht
  obtain ⟨y, hy⟩ := sel.at_height t
  have hle : SpecLE y x := specLE_iff_specializes.mpr (hx.specializes trivial)
  exact (ht.trans_eq hy.symm).not_ge (ht_mono (spec_sub.mp hle))

theorem Selected.not_baire (sel : Selected X) : ¬ BaireSpace X := by
  intro h
  let : PreirreducibleSpace X := ⟨sel.irreducible.2⟩
  let : Nonempty X := sel.irreducible.1.to_subtype.map Subtype.val
  let D (n : ℕ) := {x : X | (n : ℚ) < x.val.ht}
  have ho (n) : IsOpen (D n) := (open_height n).preimage continuous_subtypeVal
  have hd (n) : Dense (D n) := by
    obtain ⟨t, ht⟩ := exists_gt (n : ℚ)
    obtain ⟨y, hy⟩ := sel.at_height t
    exact (ho n).dense ⟨y, ht.trans_eq hy.symm⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨n, hn⟩ := exists_nat_gt x.val.ht
  exact hn.not_ge (show (n : ℚ) < x.val.ht from mem_iInter.mp hx n).le

/-- No increasing sequence can meet all the height requirements. -/
theorem no_selection (f : ℕ → X) (hm : Monotone f) :
    ¬∀ n : ℕ, (n : ℚ) < (f n).val.ht := by
  intro h
  let g := fun n ↦ (f n).val
  have hg : Monotone g := fun _ _ h ↦ hm h
  obtain ⟨z, hl, _⟩ := complete (range g) (range_nonempty _)
    (directedOn_range.mpr hg.directed_le)
  obtain ⟨n, hn⟩ := exists_nat_gt z.ht
  exact hn.not_ge ((h n).le.trans (ht_mono (hl.1 (mem_range_self n))))

theorem Selected.countable_up (sel : Selected X) (x : X) :
    {y | SpecLE x y}.Countable := by
  have h := (sel.cone_countable x.property).preimage
    (f := (Subtype.val : X → HeDcpo)) Subtype.val_injective
  exact h.mono fun _ hy ↦ spec_sub.mp hy

/-- The continuum hypothesis suffices to refute the sequential version
of first-countable locally compact Scott sobriety. -/
theorem counterexample (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), DSpace Y ∧ ScottTopologySpace Y ∧
      LocallyCompactSpace Y ∧ Wins Y ∧ FrechetUrysohnSpace Y ∧ SequentialSpace Y ∧
      IsIrreducible (univ : Set Y) ∧ ¬SoberSpace Y ∧ ¬BaireSpace Y ∧
      (∀ x : Y, {y | SpecLE x y}.Countable) ∧ ∀ x : Y, ¬IsGδ {y | SpecLE x y} := by
  obtain ⟨X, sel⟩ := selected_exists hCH
  exact ⟨X, inferInstance, sel.dSpace, sel.scott, sel.locallyCompact, sel.wins, sel.wins.frechet,
    sel.sequential, sel.irreducible, sel.not_sober, sel.not_baire, sel.countable_up, sel.not_gdelta⟩

end TopologyByExample.SequentialScott
