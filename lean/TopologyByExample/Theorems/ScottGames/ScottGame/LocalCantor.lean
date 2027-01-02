/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Blockers
public import TopologyByExample.Theorems.ScottGames.ScottGame.Cantor
public import TopologyByExample.Theorems.ScottGames.ScottGame.CompactOpen

/-!
# The local Cantor obstruction for winning points

For each neighbourhood V, take all points dominating a compact
antichain in V mapping onto Cantor space. On their complement the
neighbourhood filter of a winning point is countably generated.

The approximation argument adapts ScottCompactAntichains, replacing
the cardinal bound by the finite transversal dichotomy. It uses no
directed completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

variable {X : Type*} [TopologicalSpace X]

private theorem minima [T0Space X] {K : Set X} (hk : IsCompact K) :
    ∃ M ⊆ K, IsCompact M ∧ IsAntichain SpecLE M ∧ K ⊆ saturation M := by
  let M := {x ∈ K | ∀ y ∈ K, SpecLE y x → y = x}
  have sub : M ⊆ K := fun _ h ↦ h.1
  have cov : K ⊆ saturation M := by
    intro x hx
    obtain ⟨m, hm, hmx, hmin⟩ := CoherentScott.exists_minimal_below hk hx
    exact mem_saturation_iff.mpr ⟨m, ⟨hm, fun z hz h ↦ h.antisymm (hmin _ hz h)⟩, hmx⟩
  refine ⟨M, sub, ?_, fun x hx y hy hne hxy ↦ hne (hy.2 x hx.1 hxy), cov⟩
  apply isCompact_of_finite_subcover
  intro ι U ho hm
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho
    (fun _ h ↦ cov h _ ⟨isOpen_iUnion ho, hm⟩)
  exact ⟨t, sub.trans ht⟩

variable [T0Space X] [ScottTopologySpace X]

/-- Within one principal ideal, minimal sets without Cantor quotients suffice for the
finite transversal argument even if the ideal itself is large. -/
private theorem slice {V K L : Set X} {x : X} (hx : x ∉ cantorBelow V)
    (hk : IsCompact K) (hl : IsCompact L) (hkv : K ⊆ V) (hlk : L ⊆ interior K) :
    ∃ T : Set X, T.Finite ∧ T ⊆ K ∩ closure {x} ∧ L ∩ closure {x} ⊆ saturation T := by
  obtain ⟨M, hm, hc, ha, hcov⟩ := minima (hk.inter_right (isClosed_closure (s := {x})))
  let S := L ∩ closure ({x} : Set X)
  let F (y : S) := closure ({y.val} : Set X)
  have visits (s : ℕ → S) : ∃ d ∈ M, ∃ᶠ n in atTop, d ∈ F (s n) := by
    obtain ⟨d, hd, h⟩ := CoherentScott.exists_lower_bound isOpen_interior
      (ScottDenseLower.compact_wayBelow hl hlk) (fun n ↦ (s n).val)
      (fun n ↦ (s n).property.1)
    obtain ⟨i, -, hi⟩ := h 0
    obtain ⟨m, hm, hmd⟩ := mem_saturation_iff.mp (hcov
      ⟨interior_subset hd, hi.trans (s i).property.2⟩)
    refine ⟨m, hm, frequently_atTop.mpr fun n ↦ ?_⟩
    obtain ⟨k, hk, hdk⟩ := h n
    exact ⟨k, hk, hmd.trans hdk⟩
  rcases compact_transversal_or_cantor hc F (fun _ ↦ isClosed_closure) visits with
    ⟨T, ht, htm, hit⟩ | ⟨D, hd, f, hf, hf'⟩
  · exact ⟨T, ht, htm.trans hm, fun y hy ↦ mem_saturation_iff.mpr (hit ⟨y, hy⟩)⟩
  have : CompactSpace M := isCompact_iff_compactSpace.mp hc
  have sub : Subtype.val '' D ⊆ M := fun _ ⟨m, _, he⟩ ↦ he ▸ m.property
  let g := ((IsEmbedding.subtypeVal (p := fun y ↦ y ∈ M)).homeomorphImage D).symm
  exact (hx ⟨_, (sub.trans hm).trans (inter_subset_left.trans hkv),
    hd.isCompact.image continuous_subtypeVal, ha.subset sub, fun _ hy ↦ (hm (sub hy)).2,
    f ∘ g, hf.comp g.continuous, hf'.comp g.surjective⟩).elim

variable [LocallyCompactSpace X]

/-- The representatives given by finite lower covers reduce approximation
on an arbitrary set of points to approximation in finitely many ideals. -/
theorem approx_off_cantor {D V : Set X} (hD : ∀ x ∈ D, x ∉ cantorBelow V)
    {U : Set X} (hu : IsOpen U) (huv : U ⊆ V) {x : X} (hx : x ∈ U) :
    ∃ F : Set X, F.Finite ∧ F ⊆ U ∧
      (∀ y ∈ F, ∃ z ∈ D, SpecLE y z) ∧ ∃ W ∈ 𝓝 x, W ∩ D ⊆ saturation F := by
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  obtain ⟨K, hxk, hku, hk⟩ := LocallyCompactSpace.local_compact_nhds _ _ (hu.mem_nhds hx)
  obtain ⟨L, hxl, hlk, hl⟩ := LocallyCompactSpace.local_compact_nhds _ _
    (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hxk))
  obtain ⟨W, hw, hxw, hwl⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hxl)
  obtain ⟨S, hs, hsub, hcov⟩ := CoherentScott.finiteLowerCovers (A := univ)
    (fun _ _ _ _ ↦ trivial) isOpen_interior hwl (W ∩ D) (fun _ h ↦ ⟨trivial, h.1⟩)
  choose T ht htk htl using fun s : S ↦
    slice (hD s.val (hsub s.property).2) hk hl (hku.trans huv) hlk
  have : Finite S := hs
  refine ⟨⋃ s, T s, finite_iUnion ht, ?_, ?_, W, hw.mem_nhds hxw, ?_⟩
  · intro y hy
    obtain ⟨s, h⟩ := mem_iUnion.mp hy
    exact hku (htk s h).1
  · intro y hy
    obtain ⟨s, h⟩ := mem_iUnion.mp hy
    exact ⟨s.val, (hsub s.property).2, (htk s h).2⟩
  intro y hy
  obtain ⟨s, hs, d, hd, hdy, hds⟩ := hcov y hy
  obtain ⟨a, ha, had⟩ := mem_saturation_iff.mp (htl ⟨s, hs⟩ ⟨interior_subset hd.2, hds⟩)
  exact mem_saturation_iff.mpr ⟨a, mem_iUnion.mpr ⟨_, ha⟩, had.trans hdy⟩

/-- The trace away from the Cantor obstruction has a countable base. -/
theorem TraceBases.off_cantor {x : X} {u : Moves X} (h : TraceBases x u)
    {V : Set X} (hv : V ∈ 𝓝 x) {D : Set X} (hd : ∀ y ∈ D, y ∉ cantorBelow V) :
    (𝓝[D] x).IsCountablyGenerated := by
  apply h.countable_trace D
  intro U hu
  have hx := mem_interior_iff_mem_nhds.mpr (inter_mem hu hv)
  obtain ⟨F, hf, hs, -, W, hw, he⟩ :=
    approx_off_cantor hd isOpen_interior (interior_subset.trans inter_subset_right) hx
  obtain ⟨f, hf'⟩ := (hf.countable.insert x).exists_eq_range (insert_nonempty _ _)
  refine ⟨W, hw, f, fun n ↦ ?_, fun y hy ↦ ?_⟩
  · rcases (show f n ∈ insert x F from hf'.symm ▸ mem_range_self n) with h | h
    · exact h ▸ mem_of_mem_nhds hu
    exact (interior_subset (hs h)).1
  obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (he hy)
  obtain ⟨n, rfl⟩ := (show z ∈ range f from hf' ▸ mem_insert_of_mem _ hz)
  exact ⟨n, hzy⟩

/-- Failure of countable character is visible just on the points dominating
such antichains in V, even after restricting to any given bad trace. -/
theorem TraceBases.on_cantor {x : X} {u : Moves X} (h : TraceBases x u)
    {V : Set X} (hv : V ∈ 𝓝 x) {D : Set X} (hd : ¬(𝓝[D] x).IsCountablyGenerated) :
    ¬(𝓝[D ∩ cantorBelow V] x).IsCountablyGenerated := by
  intro hc
  have h' : (𝓝[D \ cantorBelow V] x).IsCountablyGenerated :=
    h.off_cantor hv (fun _ hy ↦ hy.2)
  apply hd
  have e : 𝓝[D] x = 𝓝[D ∩ cantorBelow V] x ⊔ 𝓝[D \ cantorBelow V] x := by
    rw [← nhdsWithin_union, inter_union_sdiff]
  rw [e]
  infer_instance

/-- One family of size at most ℵ₁ suffices simultaneously for every V. -/
theorem TraceBases.reflect_cantor {x : X} {u : Moves X} (h : TraceBases x u)
    (hx : ¬(𝓝 x).IsCountablyGenerated) :
    ∃ f : OmegaOne × ℕ → X, ∀ V ∈ 𝓝 x,
      ¬(𝓝[range f ∩ cantorBelow V] x).IsCountablyGenerated := by
  obtain ⟨f, hf⟩ := h.reflect hx
  exact ⟨f, fun _ hv ↦ h.on_cantor hv hf⟩

/-- One neighbourhood U and one collection D of size at most ℵ₁ work
simultaneously against every move. A reply in D can avoid all upper
cones of a prescribed countable subset of U, and dominate a compact
antichain mapping onto Cantor space inside the move itself. -/
theorem TraceBases.cantor_replies {x : X} {u : Moves X} (h : TraceBases x u)
    (hx : ¬(𝓝 x).IsCountablyGenerated) :
    ∃ f : OmegaOne × ℕ → X, ∃ U ∈ 𝓝 x, ∀ V ∈ 𝓝 x, ∀ R ⊆ U, R.Countable →
      ∃ y ∈ V ∩ range f, y ∈ cantorBelow V ∧ y ∉ saturation R := by
  obtain ⟨f, hf⟩ := h.reflect hx
  refine ⟨f, ?_⟩
  by_contra! hn
  apply hf
  apply h.countable_trace
  intro U hu
  obtain ⟨V, hv, R, hr, hc, he⟩ := hn U hu
  have ha := mem_interior_iff_mem_nhds.mpr (inter_mem hu hv)
  obtain ⟨F, hfin, hs, -, W, hw, hcov⟩ :=
    approx_off_cantor (D := (cantorBelow V)ᶜ) (fun _ hy ↦ hy) isOpen_interior
      (interior_subset.trans inter_subset_right) ha
  have sub : insert x (R ∪ F) ⊆ U :=
    insert_subset (mem_of_mem_nhds hu) (union_subset hr (hs.trans
      (interior_subset.trans inter_subset_left)))
  obtain ⟨g, hg⟩ := ((hc.union hfin.countable).insert x).exists_eq_range (insert_nonempty _ _)
  refine ⟨W ∩ V, inter_mem hw hv, g, fun n ↦ sub (hg.symm ▸ mem_range_self n), ?_⟩
  intro y hy
  have sat : y ∈ saturation (R ∪ F) := by
    by_cases ht : y ∈ cantorBelow V
    · obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (he y ⟨hy.1.2, hy.2⟩ ht)
      exact mem_saturation_iff.mpr ⟨z, Or.inl hz, hzy⟩
    obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (hcov ⟨hy.1.1, ht⟩)
    exact mem_saturation_iff.mpr ⟨z, Or.inr hz, hzy⟩
  obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp sat
  obtain ⟨i, rfl⟩ := (show z ∈ range g from hg ▸ mem_insert_of_mem _ hz)
  exact ⟨i, hzy⟩

/-- A legal play converging to x can avoid both the target cone and all
previous reply cones. Every reply dominates a Cantor quotient inside the
move in which it was chosen. -/
theorem escaping_play {x : X} {u : Moves X} (hu : ∀ n a, u n a ∈ 𝓝 x)
    (hw : ∀ z : ℕ → X, (∀ n, z n ∈ u n (fun i ↦ z i)) → Tendsto z atTop (𝓝 x))
    (hx : ¬(𝓝 x).IsCountablyGenerated) :
    ∃ z : ℕ → X, Tendsto z atTop (𝓝 x) ∧ ∀ n,
      z n ∈ u n (fun i ↦ z i) ∧ z n ∈ cantorBelow (u n (fun i ↦ z i)) ∧
      ¬SpecLE x (z n) ∧ ∀ i < n, ¬SpecLE (z i) (z n) := by
  obtain ⟨f, U, hU, h⟩ := (traceBases_of_winning hu hw).cantor_replies hx
  have step (n : ℕ) (a : Fin n → U) :
      ∃ y : U, y.val ∈ u n (Subtype.val ∘ a) ∧ y.val ∈ cantorBelow (u n (Subtype.val ∘ a)) ∧
        ¬SpecLE x y.val ∧ ∀ i, ¬SpecLE (a i).val y.val := by
    let V := u n (Subtype.val ∘ a)
    let R := range (Subtype.val ∘ a)
    have hR : R ⊆ U := fun _ ⟨i, he⟩ ↦ he ▸ (a i).property
    obtain ⟨y, ⟨⟨hy, hy'⟩, -⟩, ⟨M, hm, hk, ha, hl, hs⟩, hn⟩ :=
      h (V ∩ U) (inter_mem (hu _ _) hU) (insert x R) (insert_subset (mem_of_mem_nhds hU) hR)
        ((finite_range _).countable.insert x)
    exact ⟨⟨y, hy'⟩, hy, ⟨M, hm.trans inter_subset_left, hk, ha, hl, hs⟩,
      fun hxy ↦ hn (mem_saturation_iff.mpr ⟨x, mem_insert _ _, hxy⟩),
      fun i hi ↦ hn (mem_saturation_iff.mpr
        ⟨_, mem_insert_of_mem _ (mem_range_self (f := Subtype.val ∘ a) i), hi⟩)⟩
  choose g hg using step
  let F (n : ℕ) (a : ∀ i < n, U) := g n fun i ↦ a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n : ℕ) : s n = g n (fun i ↦ s i) := WellFounded.fix_eq _ _ _
  have hs (n : ℕ) : (s n).val ∈ u n (fun i ↦ (s i).val) ∧
      (s n).val ∈ cantorBelow (u n (fun i ↦ (s i).val)) ∧ ¬SpecLE x (s n).val ∧
      ∀ i < n, ¬SpecLE (s i).val (s n).val := by
    rw [he n]
    have hh := hg n (fun i ↦ s i)
    exact ⟨hh.1, hh.2.1, hh.2.2.1, fun i hi ↦ hh.2.2.2 ⟨i, hi⟩⟩
  exact ⟨_, hw (fun n ↦ (s n).val) (fun n ↦ (hs n).1), hs⟩

end TopologyByExample.ScottGame
