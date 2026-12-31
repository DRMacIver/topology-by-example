/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RationalCube.Density

/-!
# Countable traces in a finally dense subgroup

Close a countable initial segment under the thresholds for all its finite
tests. On any infinite trace this leaves the remaining coordinates free.
A countable set of witnesses thus suffices for tightness. When each prefix
is realized, a cluster point in the full cube can also be lifted back to
the subgroup.

The argument follows Deklan Webster's treatment of hereditarily finally dense sets in
`FinallyDense`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RationalCube

private theorem injective {f : Word →+ Cube} (h : Final f) : Injective f := by
  suffices hk : ∀ x, f x = 0 → x = 0 by
    intro x y he
    exact sub_eq_zero.mp (hk _ (by rw [map_sub, he, sub_self]))
  intro x hx
  by_contra hn
  have hi : Injective (fun n : ℕ ↦ n • x) := by
    intro n m he
    exact Nat.cast_injective (R := ℤ) (by
      apply smul_left_injective ℤ hn
      simpa using he)
  obtain ⟨β, hβ⟩ := h _ (infinite_range_of_injective hi)
  obtain ⟨z, hz⟩ := exists_ne (0 : UnitAddCircle)
  obtain ⟨V, hv, -, hs⟩ := (isBasis_countableBasis UnitAddCircle).exists_subset_of_mem_open
    (show z ∈ ({0} : Set UnitAddCircle)ᶜ from hz) isClosed_singleton.isOpen_compl
  let u : Arc := ⟨V, hv⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (hβ {β} (by simp) (fun _ ↦ u)).nonempty
  have hv' := (accepts_test ..).mp hn β (Finset.mem_singleton_self _)
  rw [map_nsmul, hx, smul_zero] at hv'
  exact hs hv' rfl

private theorem basic {x : Cube} {U : Set Cube} (h : U ∈ 𝓝 x) :
    ∃ (a : Finset OmegaOne) (u : OmegaOne → Arc),
      accepts (test a u) x ∧ ∀ y, accepts (test a u) y → y ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨a, v, hm, hs⟩ := isOpen_pi_iff.mp ho x hx
  have hu (i : OmegaOne) : ∃ W : Arc, x i ∈ W.val ∧ (i ∈ a → W.val ⊆ v i) := by
    by_cases hi : i ∈ a
    · obtain ⟨W, hw, hiw, hwv⟩ := (isBasis_countableBasis UnitAddCircle).exists_subset_of_mem_open
        (hm i hi).2 (hm i hi).1
      exact ⟨⟨W, hw⟩, hiw, fun _ ↦ hwv⟩
    · obtain ⟨W, hw, hiw, -⟩ := (isBasis_countableBasis UnitAddCircle).exists_subset_of_mem_open
        (mem_univ (x i)) isOpen_univ
      exact ⟨⟨W, hw⟩, hiw, fun h ↦ (hi h).elim⟩
  choose u hu hsub using hu
  exact ⟨a, u, (accepts_test ..).mpr (fun i _ ↦ hu i),
    fun y hy ↦ hv (hs fun i hi ↦ hsub i hi ((accepts_test ..).mp hy i hi))⟩

private theorem open_test (b : Test) : IsOpen {x | accepts b x} := by
  simp only [accepts, ofPred_forall]
  exact isOpen_biInter_finset fun p _ ↦
    (isOpen_of_mem_countableBasis p.2.property).preimage (continuous_apply p.1)

private theorem closed_stage (g : Test → OmegaOne) :
    ∃ β, ∀ b, Below b β → g b ≤ β := by
  have hb (a : Finset OmegaOne) : ∃ γ, ∀ b : Test, (∀ p ∈ b, p.1 ∈ a) → g b ≤ γ := by
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable ((countable_tests a.countable_toSet).image g)
    exact ⟨γ, fun b h ↦ hγ (mem_image_of_mem _ h)⟩
  choose v hv using hb
  obtain ⟨β, -, hβ⟩ := FinallyDense.exists_closed (fun a _ ↦ v a) ⊥
  refine ⟨β, fun b h ↦ (hv (b.image Prod.fst) b ?_).trans (hβ _ ∅ ?_ (by simp))⟩
  · exact fun p hp ↦ Finset.mem_image_of_mem _ hp
  · intro i hi
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hi
    exact h p hp

variable {G : Type} {e : G → Word} {f : Word →+ Cube}

private def slice (g : G → Cube) (A : Set G) (b : Test) : Set G :=
  {x ∈ A | accepts b (g x)}

private theorem witnesses (hf : Final f) (he : Injective e) (A : Set G) :
    ∃ (β : OmegaOne) (C : Set G), C ⊆ A ∧ C.Countable ∧
      ∀ b, Below b β →
        (slice (f ∘ e) A b).Finite ∧ slice (f ∘ e) A b ⊆ C ∨
        ∀ (a : Finset OmegaOne), (∀ i ∈ a, β ≤ i) → ∀ u,
          (slice (f ∘ e) (slice (f ∘ e) C b) (test a u)).Infinite := by
  have chooseOne (B : Set G) :
      ∃ (V : Set G) (γ : OmegaOne), V ⊆ B ∧ V.Countable ∧ (B.Finite ∧ B ⊆ V ∨
        ∀ (a : Finset OmegaOne), (∀ i ∈ a, γ ≤ i) → ∀ u,
          (slice (f ∘ e) V (test a u)).Infinite) := by
    rcases B.finite_or_infinite with hb | hb
    · exact ⟨B, ⊥, Subset.rfl, hb.countable, .inl ⟨hb, Subset.rfl⟩⟩
    obtain ⟨V, hv, hc, hi⟩ := hb.exists_subset_countable_infinite
    obtain ⟨γ, hγ⟩ := hf _ (hi.image he.injOn)
    refine ⟨V, γ, hv, hc, .inr fun a ha u ↦ ?_⟩
    apply Set.Infinite.of_image e
    apply (hγ a ha u).mono
    rintro _ ⟨⟨x, hx, rfl⟩, hm⟩
    exact ⟨x, ⟨hx, hm⟩, rfl⟩
  choose V γ hv hc hm using fun b ↦ chooseOne (slice (f ∘ e) A b)
  obtain ⟨β, hβ⟩ := closed_stage γ
  let C := ⋃ b ∈ {b | Below b β}, V b
  have hs (b) (h : Below b β) : V b ⊆ C := subset_biUnion_of_mem h
  refine ⟨β, C, ?_, (countable_below β).biUnion fun i _ ↦ hc i, fun b hb ↦ ?_⟩
  · intro x hx
    obtain ⟨b, -, hx⟩ := mem_iUnion₂.mp hx
    exact (hv b hx).1
  rcases hm b with ⟨hfin, hsub⟩ | hd
  · exact .inl ⟨hfin, hsub.trans (hs b hb)⟩
  right
  intro a ha u
  apply (hd a (fun i hi ↦ (hβ b hb).trans (ha i hi)) u).mono
  intro x hx
  exact ⟨⟨hs b hb hx.1, (hv b hx.1).2⟩, hx.2⟩

private theorem split {β : OmegaOne} {a : Finset OmegaOne} {u : OmegaOne → Arc}
    {x : Cube} (hx : accepts (test a u) x) :
    ∃ (b : Test) (t : Finset OmegaOne), Below b β ∧ accepts b x ∧
      (∀ i ∈ t, β ≤ i) ∧ (∀ y, accepts (test a u) y → accepts b y) ∧
      ∀ y, accepts b y → accepts (test t u) y → accepts (test a u) y := by
  let s := a.filter (· < β)
  let t := a.filter (β ≤ ·)
  have hs (y : Cube) (hy : accepts (test a u) y) : accepts (test s u) y :=
    (accepts_test ..).mpr fun i hi ↦ (accepts_test ..).mp hy i (Finset.mem_filter.mp hi).1
  refine ⟨test s u, t, ?_, hs x hx, fun _ hi ↦ (Finset.mem_filter.mp hi).2, hs, ?_⟩
  · intro p hp
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hp
    exact (Finset.mem_filter.mp hi).2
  intro y h1 h2
  refine (accepts_test ..).mpr fun i hi ↦ ?_
  rcases lt_or_ge i β with h | h
  · exact (accepts_test ..).mp h1 i (Finset.mem_filter.mpr ⟨hi, h⟩)
  · exact (accepts_test ..).mp h2 i (Finset.mem_filter.mpr ⟨hi, h⟩)

private theorem tight (hf : Final f) (he : Injective e) :
    @CountablyTightSpace G (induced (f ∘ e) inferInstance) := by
  let := induced (f ∘ e) inferInstance
  constructor
  intro A x hx
  obtain ⟨β, C, hc, hcount, h⟩ := witnesses hf he A
  refine ⟨C, hc, hcount, mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := (mem_nhds_induced _ _ _).mp hu
  obtain ⟨a, u, hm, hsub⟩ := basic hv
  obtain ⟨b, t, hb, -, ht, hl, hr⟩ := split (β := β) hm
  rcases h b hb with ⟨-, hbc⟩ | hd
  · have hn := (open_test _).mem_nhds (show (f ∘ e) x ∈ {y | accepts (test a u) y} from hm)
    obtain ⟨z, hz, hza⟩ := mem_closure_iff_nhds.mp hx _
      ((mem_nhds_induced _ _ _).mpr ⟨_, hn, Subset.rfl⟩)
    exact ⟨z, hs (hsub _ hz), hbc ⟨hza, hl _ hz⟩⟩
  obtain ⟨z, ⟨hzc, hzb⟩, hzt⟩ := (hd t ht u).nonempty
  exact ⟨z, hs (hsub _ (hr _ hzb hzt)), hzc⟩

private theorem countablyCompact (hf : Final f) (he : Injective e) (hc : Covers f)
    (hr : ∀ i, Finsupp.single i 1 ∈ range e) :
    @CountablyCompactSpace G (induced (f ∘ e) inferInstance) := by
  let := induced (f ∘ e) inferInstance
  have hi : IsEmbedding (f ∘ e) := ⟨⟨rfl⟩, (injective hf).comp he⟩
  have : T2Space G := hi.t2Space
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun A _ ha ↦ ?_)
  obtain ⟨β, C, hca, -, hw⟩ := witnesses hf he A
  obtain ⟨x, -, hx⟩ := (isCompact_univ (X := Cube)).isCountablyCompact.exists_accPt_of_infinite
    (subset_univ _) (ha.image ((injective hf).comp he).injOn)
  obtain ⟨i, hi⟩ := hc β x
  obtain ⟨z, hz⟩ := hr i
  refine ⟨z, mem_univ _, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := (mem_nhds_induced _ _ _).mp hu
  obtain ⟨a, u, hm, hsub⟩ := basic hv
  obtain ⟨b, t, hb, hbz, ht, -, h⟩ := split (β := β) hm
  rcases hw b hb with ⟨hfin, -⟩ | hd
  · have hxb : accepts b x := by
      intro p hp
      rw [← hi _ (hb p hp), ← hz]
      exact hbz p hp
    have hinf := Set.Infinite.of_accPt (hx.nhds_inter ((open_test b).mem_nhds hxb))
    exfalso
    apply hinf
    apply (hfin.image (f ∘ e)).subset
    rintro _ ⟨hmb, w, hwa, rfl⟩
    exact ⟨w, ⟨hwa, hmb⟩, rfl⟩
  obtain ⟨w, ⟨⟨hwc, hwb⟩, hwt⟩, hne⟩ :=
    ((hd t ht u).sdiff (finite_singleton z)).nonempty
  exact ⟨w, ⟨hs (hsub _ (h _ hwb hwt)), hca hwc⟩, hne⟩

/-- Every intermediate group between the integral and rational direct sums inherits
a countably compact Hausdorff group topology of countable tightness. -/
theorem topology_of_embedding [AddCommGroup G] (h : (𝔠 : Cardinal.{0}) = ℵ₁)
    (d : G →+ Word) (hd : Injective d) (hr : ∀ i, Finsupp.single i 1 ∈ range d) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      @CountablyCompactSpace G t ∧ @CountablyTightSpace G t := by
  obtain ⟨f, hf, hc⟩ := exists_final h
  let := induced (f ∘ d) inferInstance
  have hi : IsEmbedding (f ∘ d) := ⟨⟨rfl⟩, (injective hf).comp hd⟩
  exact ⟨_, isTopologicalAddGroup_induced (f.comp d), hi.t2Space,
    countablyCompact hf hd hc hr, tight hf hd⟩

end TopologyByExample.OpenProblems.Resolved.RationalCube
