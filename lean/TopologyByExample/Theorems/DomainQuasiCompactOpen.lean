/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Theorems.QuasiGenerated
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.LeafBundle011

/-!
# Convergent play from countably many open sets near compact neighbourhoods

On a compact neighbourhood, a countable family can suffice even if it
does not give a neighbourhood base at every point. We only need it to
refine the neighbourhoods of some point below each cluster point of the
marks. The chosen points have irreducible closure, so quasi-sobriety
supplies the limit of the play.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- To force convergence in a quasi-sober space it suffices to find
countably many sets on a compact neighbourhood which locally refine
the neighbourhoods of points inside the prescribed open set. -/
theorem of_countable_tests [QuasiSober X]
    (h : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ K : Set X, K ∈ 𝓝 x ∧ IsCompact K ∧
      ∃ T : ℕ → Set X, ∀ y ∈ K, ∃ f ∈ U, ∀ V ∈ 𝓝 f, ∃ n, T n ∈ 𝓝 y ∧ T n ⊆ V) :
    ConvergentlyStronglyChoquetSpace X := by
  classical
  have pick (p : X × Set X) : ∃ (K : Set X) (T : ℕ → Set X), p.2 ∈ 𝓝 p.1 →
      K ∈ 𝓝 p.1 ∧ IsCompact K ∧
      ∀ y ∈ K, ∃ f ∈ interior p.2, ∀ V ∈ 𝓝 f, ∃ n, T n ∈ 𝓝 y ∧ T n ⊆ V := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨K, hk, hc, T, ht⟩ := h _ isOpen_interior _ (mem_interior_iff_mem_nhds.mpr hp)
      exact ⟨K, T, fun _ ↦ ⟨hk, hc, ht⟩⟩
    · exact ⟨∅, fun _ ↦ ∅, fun h ↦ (hp h).elim⟩
  choose K T hk using pick
  let guard (x : X) (S : Set X) := if S ∈ 𝓝 x then S else univ
  let V (n : ℕ) (t : Fin n → X × Set X) (p : X × Set X) :=
    p.2 ∩ K p ∩ ⋂ i : Fin n, ⋂ j : Fin n, guard p.1 (T (t i) j)
  refine ⟨V, fun n t p hp ↦ ⟨?_, inter_subset_left.trans inter_subset_left⟩, ?_⟩
  · refine inter_mem (inter_mem hp (hk p hp).1) (iInter_mem.mpr fun i ↦
      iInter_mem.mpr fun j ↦ ?_)
    unfold guard
    split
    · assumption
    · exact univ_mem
  intro p hp hn
  have ha : Antitone fun n ↦ (p n).2 :=
    antitone_nat_of_succ_le fun n ↦ (hn n).trans (inter_subset_left.trans inter_subset_left)
  have reach (i : ℕ) : ∃ f ∈ interior (p i).2, ∀ U ∈ 𝓝 f, ∃ m, (p m).2 ⊆ U := by
    have hev : ∀ᶠ m in atTop, (p m).1 ∈ K (p i) := by
      filter_upwards [eventually_ge_atTop (i + 1)] with m hm
      exact (hn i (ha hm (mem_of_mem_nhds (hp m)))).1.2
    obtain ⟨y, hy, hc⟩ := (hk _ (hp i)).2.1.exists_mapClusterPt_of_frequently
      (f := fun m ↦ (p m).1) hev.frequently
    obtain ⟨f, hf, ht⟩ := (hk _ (hp i)).2.2 y hy
    refine ⟨f, hf, fun U hu ↦ ?_⟩
    obtain ⟨j, hj, hs⟩ := ht U hu
    have hfreq := mapClusterPt_iff_frequently.mp hc _ (interior_mem_nhds.mpr hj)
    obtain ⟨m, hm, hm'⟩ := (hfreq.and_eventually (eventually_gt_atTop (max i j))).exists
    obtain ⟨hi, hj'⟩ := max_lt_iff.mp hm'
    refine ⟨m + 1, fun z hz ↦ hs ?_⟩
    have ht' : z ∈ guard (p m).1 (T (p i) j) :=
      mem_iInter.mp (mem_iInter.mp (hn m hz).2 ⟨i, hi⟩) ⟨j, hj'⟩
    unfold guard at ht'
    rwa [ite_eq_left (mem_interior_iff_mem_nhds.mp hm)] at ht'
  choose f hf ht using reach
  have hirr : IsIrreducible (range f) := by
    refine ⟨range_nonempty _, ?_⟩
    rintro U W hu hw ⟨_, ⟨i, rfl⟩, hi⟩ ⟨_, ⟨j, rfl⟩, hj⟩
    obtain ⟨k, hk⟩ := ht i U (hu.mem_nhds hi)
    obtain ⟨l, hl⟩ := ht j W (hw.mem_nhds hj)
    have hm := interior_subset (hf (max k l))
    exact ⟨_, mem_range_self (max k l), hk (ha (le_max_left _ _) hm),
      hl (ha (le_max_right _ _) hm)⟩
  obtain ⟨z, hz⟩ := QuasiSober.sober hirr.closure isClosed_closure
  refine ⟨z, fun n ↦ interior_subset ?_, fun U hu ↦ ?_⟩
  · exact (hz.specializes (subset_closure (mem_range_self n))).mem_open isOpen_interior (hf n)
  · obtain ⟨_, hx, i, rfl⟩ := mem_closure_iff.mp hz.mem _ isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hu)
    exact ht i _ (mem_interior_iff_mem_nhds.mp hx)

/-- A compact neighbourhood covered from below by countably many points
of countable character admits countably many tests. -/
theorem of_countable_approx [QuasiSober X]
    (h : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ K : Set X, K ∈ 𝓝 x ∧ IsCompact K ∧
      ∃ C : Set X, C.Countable ∧ C ⊆ U ∧ K ⊆ saturation C ∧
        ∀ c ∈ C, (𝓝 c).IsCountablyGenerated) :
    ConvergentlyStronglyChoquetSpace X := by
  apply of_countable_tests
  intro U ho x hx
  obtain ⟨K, hk, hc, C, hC, hs, hsat, hbase⟩ := h U ho x hx
  have : Countable C := hC.to_subtype
  obtain ⟨c, hc', -⟩ := mem_saturation_iff.mp (hsat (mem_of_mem_nhds hk))
  have : Nonempty C := ⟨⟨c, hc'⟩⟩
  have basis (c : C) : ∃ B : ℕ → Set X, (𝓝 c.val).HasAntitoneBasis B := by
    have := hbase _ c.property
    exact (𝓝 c.val).exists_antitone_basis
  choose B hb using basis
  let T := fun p : C × ℕ ↦ B p.1 p.2
  obtain ⟨t, ht⟩ := (countable_range T).exists_eq_range (range_nonempty T)
  refine ⟨K, hk, hc, t, fun y hy ↦ ?_⟩
  obtain ⟨f, hf, hfy⟩ := mem_saturation_iff.mp (hsat hy)
  refine ⟨f, hs hf, fun V hv ↦ ?_⟩
  obtain ⟨n, hn⟩ := (hb ⟨f, hf⟩).mem_iff.mp hv
  obtain ⟨m, hm⟩ := ht ▸ mem_range_self (f := T) (⟨f, hf⟩, n)
  exact ⟨m, hm.symm ▸ (specLE_iff_specializes.mp hfy) ((hb ⟨f, hf⟩).mem n), hm.symm ▸ hn⟩

/-- In particular, finite approximations suffice for a first-countable d-space. -/
theorem of_finite_approx [DSpace X] [FirstCountableTopology X]
    (h : ∀ {U : Set X}, IsOpen U → ∀ {x : X}, x ∈ U →
      ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F)) :
    ConvergentlyStronglyChoquetSpace X := by
  have := CountableScott.soberSpace_of_approx h
  apply of_countable_approx
  intro U ho x hx
  obtain ⟨F, hf, hs, hi⟩ := h ho hx
  exact ⟨saturation F, mem_interior_iff_mem_nhds.mp hi, IsCompact.saturation hf.isCompact,
    F, hf.countable, hs, Subset.rfl, fun _ _ ↦ inferInstance⟩

/-- A first-countable dcpo with a compact open basis in its Scott
topology admits a convergent strategy. -/
theorem of_compactOpenBasis [DSpace X] [FirstCountableTopology X]
    [ScottTopologySpace X] [PrespectralSpace X] : ConvergentlyStronglyChoquetSpace X := by
  have : T0Space X := DSpace.t0
  apply of_finite_approx
  intro U ho x hx
  obtain ⟨K, ⟨hko, hk⟩, hxk, hku⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
  obtain ⟨F, hf, hs, he⟩ := SecondScott.compact_open_finitely_generated hko hk
  exact ⟨F, hf, hs.trans hku, he ▸ hko.interior_eq.symm ▸ hxk⟩

/-- Local closedness pins down the limit of a constant sequence of marks. -/
theorem countableCharacter_of_isLocallyClosed (h : ConvergentlyStronglyChoquetSpace X)
    {x : X} (hx : IsLocallyClosed ({x} : Set X)) : (𝓝 x).IsCountablyGenerated := by
  obtain ⟨U, F, ho, hc, he⟩ := hx
  have hm : x ∈ U ∩ F := he.symm ▸ mem_singleton x
  obtain ⟨y, hy, hu, B, hb⟩ := h.approximate x (fun _ ↦ U) fun _ ↦ ho.mem_nhds hm.1
  have heq : y = x := by
    have hmem : y ∈ U ∩ F := ⟨hu 0, hy.mem_closed hc hm.2⟩
    rwa [← he] at hmem
  subst y
  exact hb.toHasBasis.isCountablyGenerated

/-- In a dcpo with a compact open basis in the Scott topology,
it is necessary and sufficient to have countable character at each
locally closed point. -/
theorem iff_compactOpenBasis [DSpace X] [ScottTopologySpace X] [PrespectralSpace X] :
    ConvergentlyStronglyChoquetSpace X ↔
      ∀ x : X, IsLocallyClosed ({x} : Set X) → (𝓝 x).IsCountablyGenerated := by
  refine ⟨fun h _ hx ↦ h.countableCharacter_of_isLocallyClosed hx, fun h ↦ ?_⟩
  have := SecondScott.soberSpace_of_compactOpenBasis (X := X)
  apply of_countable_approx
  intro U ho x hx
  obtain ⟨K, ⟨hko, hk⟩, hxk, hku⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
  obtain ⟨F, hf, hs, he⟩ := SecondScott.compact_open_finitely_generated hko hk
  let M := {y ∈ K | ∀ z ∈ K, SpecLE z y → z = y}
  have hm : M ⊆ F := by
    intro y hy
    obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (he ▸ hy.1 : y ∈ saturation F)
    exact hy.2 z (hs hz) hzy ▸ hz
  refine ⟨K, hko.mem_nhds hxk, hk, M, (hf.subset hm).countable, hm.trans (hs.trans hku),
    ?_, fun y hy ↦ h y ?_⟩
  · intro y hy
    obtain ⟨z, hz, hzy, hmin⟩ := SecondScott.exists_minimal_below hk hy
    exact mem_saturation_iff.mpr ⟨z, ⟨hz, hmin⟩, hzy⟩
  · refine ⟨K, closure {y}, hko, isClosed_closure, Subset.antisymm ?_ ?_⟩
    · exact singleton_subset_iff.mpr ⟨hy.1, subset_closure rfl⟩
    · exact fun z hz ↦ hy.2 z hz.1 hz.2

end TopologyByExample.ConvergentlyStronglyChoquetSpace
