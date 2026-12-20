/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness
import Mathlib.Topology.Piecewise

/-!
# Local selections from clopen families

To force an escaping sequence in the Boolean function space we modify
each row on a sequence of clopen sets accumulating at a boundary point.
No continuous limit of the row can have value one there unless it is
already a row entry. The resulting row is closed even when the original
sequence has no pointwise limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X]

private theorem contact {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n))
    {p : X} (hp : p ∈ ⋂ n, U n) (hn : p ∉ interior (⋂ n, U n))
    (n : ℕ) {V : Set X} (ho : IsOpen V) (hv : p ∈ V) :
    ∃ y ∈ V, y ∈ U n ∧ y ∉ ⋂ i, U i := by
  by_contra! h
  exact hn (mem_interior_iff_mem_nhds.mpr
    (mem_of_superset ((ho.inter (hu n).isOpen).mem_nhds ⟨hv, mem_iInter.mp hp n⟩)
      fun y hy ↦ h y hy.1 hy.2))

private theorem eventually_eq_of_tendsto {g : PointwiseFunctionSpace X Bool}
    {v : ℕ → PointwiseFunctionSpace X Bool} (h : Tendsto v atTop (𝓝 g)) (x : X) :
    ∀ᶠ i in atTop, (v i).toFun x = g.toFun x :=
  (((continuous_eval x).tendsto g).comp h).eventually
    ((isOpen_discrete {g.toFun x}).mem_nhds rfl)

private theorem closed_row {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n))
    {p : X} (hp : p ∈ ⋂ n, U n) (hn : p ∉ interior (⋂ n, U n))
    (n : ℕ) (v : ℕ → PointwiseFunctionSpace X Bool)
    (hvp : ∀ m, (v m).toFun p = true)
    (hv : ∀ y ∈ U n, y ∉ ⋂ i, U i → ∀ᶠ m in atTop, (v m).toFun y ≠ true) :
    IsClosed (range v) := by
  refine isClosed_of_closure_subset fun g hg ↦ ?_
  have hgp : g.toFun p = true := closure_minimal
    (show range v ⊆ {g | g.toFun p = true} from range_subset_iff.mpr hvp)
    (isClosed_singleton.preimage (continuous_eval p)) hg
  obtain ⟨y, hgy, hy, hny⟩ := contact hu hp hn n
    ((isOpen_discrete {true}).preimage g.toContinuousMap.continuous) hgp
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hv y hy hny)
  have hgf : g ∈ closure (v '' Iio k) := by
    refine mem_closure_iff.mpr fun V ho hv ↦ ?_
    have he : IsOpen {f : PointwiseFunctionSpace X Bool | f.toFun y = true} :=
      (isOpen_discrete {true}).preimage (continuous_eval y)
    obtain ⟨_, ⟨hm, hm'⟩, m, rfl⟩ := mem_closure_iff.mp hg _ (ho.inter he) ⟨hv, hgy⟩
    exact ⟨_, hm, m, lt_of_not_ge (fun h ↦ hk _ h hm'), rfl⟩
  have : T1Space (PointwiseFunctionSpace X Bool) := t1Space inferInstance
  rw [((finite_Iio k).image v).isClosed.closure_eq] at hgf
  exact image_subset_range _ _ hgf

private theorem escape [SequentialSpace (PointwiseFunctionSpace X Bool)]
    (v : ℕ → ℕ → PointwiseFunctionSpace X Bool) (x : X) (r : ℕ)
    (hx : ∀ n ≥ r, ∀ m, (v n m).toFun x = true)
    (hc : ∀ n, IsClosed (range (v n)))
    (hne : ∀ n m, ∃ y, (v n m).toFun y ≠ true)
    (hcov : ∀ F : Finset X, ∃ n ≥ r, ∃ m, ∀ y ∈ F, (v n m).toFun y = true) :
    ∃ (a b : ℕ → ℕ) (g : PointwiseFunctionSpace X Bool),
      (∀ i, i ≤ a i) ∧ g.toFun x = true ∧ Tendsto (fun i ↦ v (a i) (b i)) atTop (𝓝 g) := by
  let B := ⋃ n ∈ Ici r, range (v n)
  let f : PointwiseFunctionSpace X Bool := ⟨ContinuousMap.const X true⟩
  have hf : f ∈ closure B := by
    refine mem_closure_iff.mpr fun W ho hw ↦ ?_
    obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (ho.mem_nhds hw)
    obtain ⟨n, hn, m, hm⟩ := hcov F
    refine ⟨v n m, hF _ fun y hy ↦ ?_, mem_iUnion₂.mpr ⟨n, hn, mem_range_self m⟩⟩
    rw [hm y hy]
    exact mem_of_mem_nhds (hv y)
  have hnB : ¬IsSeqClosed B := by
    intro hs
    obtain ⟨n, -, m, he⟩ := mem_iUnion₂.mp (hs.isClosed.closure_subset hf)
    obtain ⟨y, hy⟩ := hne n m
    exact hy (congrArg (fun g : PointwiseFunctionSpace X Bool ↦ g.toFun y) he)
  unfold IsSeqClosed at hnB
  push Not at hnB
  obtain ⟨t, g, ht, hg, hng⟩ := hnB
  choose a ha b he using fun i ↦ mem_iUnion₂.mp (ht i)
  obtain ⟨j, hj⟩ := (eventually_eq_of_tendsto hg x).exists
  have hgx : g.toFun x = true := by
    rw [← hj, ← he j]
    exact hx _ (ha j) _
  have hindex (i : ℕ) : ∃ j ≥ i, i ≤ a j := by
    have hcl : IsClosed (⋃ n ∈ Ico r i, range (v n)) :=
      (finite_Ico r i).isClosed_biUnion fun n _ ↦ hc n
    have hnot : g ∉ ⋃ n ∈ Ico r i, range (v n) := by
      intro h
      obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp h
      exact hng (mem_iUnion₂.mpr ⟨n, hn.1, hn'⟩)
    obtain ⟨k, hk, hk'⟩ := ((eventually_ge_atTop i).and
      (hg.eventually (hcl.isOpen_compl.mem_nhds hnot))).exists
    exact ⟨k, hk, le_of_not_gt fun h ↦ hk' (mem_iUnion₂.mpr ⟨a k, ⟨ha k, h⟩, b k, he k⟩)⟩
  choose j hj hj' using hindex
  exact ⟨a ∘ j, b ∘ j, g, hj', hgx,
    (hg.comp (tendsto_atTop_mono hj tendsto_id)).congr fun i ↦ (he _).symm⟩

/-- Given countable clopen families each catching all finite sets, each point
has a clopen neighbourhood eventually covered by one choice from each member
of a subsequence of the families. -/
theorem local_clopen_selections [SequentialSpace (PointwiseFunctionSpace X Bool)]
    {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n)) (hm : Antitone U)
    (hn : ¬IsOpen (⋂ n, U n)) (W : ℕ → ℕ → Set X)
    (hw : ∀ n m, IsClopen (W n m))
    (hcov : ∀ n (F : Finset X), ∃ m, (F : Set X) ⊆ W n m) (x : X) :
    ∃ (H : Set X) (a b : ℕ → ℕ), IsClopen H ∧ x ∈ H ∧ (∀ i, i ≤ a i) ∧
      ∀ y ∈ H, ∀ᶠ i in atTop, y ∈ W (a i) (b i) := by
  classical
  have hnot : ¬ (⋂ n, U n) ⊆ interior (⋂ n, U n) :=
    fun h ↦ hn (interior_eq_iff_isOpen.mp (interior_subset.antisymm h))
  obtain ⟨p, hp, hnp⟩ := not_subset.mp hnot
  have hbound (n : ℕ) : ∃ t, ∃ y ∈ U n, y ∉ U t := by
    obtain ⟨y, -, hy, hy'⟩ := contact hu hp hnp n isOpen_univ (mem_univ _)
    obtain ⟨t, ht⟩ := not_forall.mp (fun h ↦ hy' (mem_iInter.mpr h))
    exact ⟨t, y, hy, ht⟩
  choose t y hy hyt using hbound
  let D (n m : ℕ) := U n \ U (t n + m)
  have hD (z : X) : ∀ᶠ n in atTop, ∀ m, z ∉ D n m := by
    by_cases h : z ∈ ⋂ i, U i
    · exact Eventually.of_forall fun _ _ hz ↦ hz.2 (mem_iInter.mp h _)
    obtain ⟨i, hi⟩ := not_forall.mp (fun h' ↦ h (mem_iInter.mpr h'))
    exact (eventually_ge_atTop i).mono fun _ hn' _ hz ↦ hi (hm hn' hz.1)
  have hj (n m : ℕ) : ∃ j, p ∈ W n j ∧ x ∈ W n j ∧
      (p ∈ W n m → x ∈ W n m → j = m) := by
    by_cases h : p ∈ W n m ∧ x ∈ W n m
    · exact ⟨m, h.1, h.2, fun _ _ ↦ rfl⟩
    obtain ⟨j, hs⟩ := hcov n {p, x}
    exact ⟨j, hs (by simp), hs (by simp), fun a b ↦ (h ⟨a, b⟩).elim⟩
  choose j hjp hjx hje using hj
  let S (n m : ℕ) := W n (j n m) \ D n m
  have hS (n m : ℕ) : IsClopen (S n m) :=
    (hw n _).inter ((hu n).inter (hu _).compl).compl
  let v (n m : ℕ) : PointwiseFunctionSpace X Bool :=
    ⟨⟨fun z ↦ if z ∈ S n m then true else false,
      continuous_if (fun z hz ↦ by simp [(hS n m).frontier_eq] at hz)
        continuousOn_const continuousOn_const⟩⟩
  have hv (n m : ℕ) (z : X) : (v n m).toFun z = true ↔ z ∈ S n m := by
    change (if z ∈ S n m then true else false) = true ↔ _
    simp only [ite_eq_left_iff, Bool.false_eq_true, imp_false, not_not]
  obtain ⟨r, hr⟩ := eventually_atTop.mp (hD x)
  have hx (n : ℕ) (hn' : r ≤ n) (m : ℕ) : (v n m).toFun x = true :=
    (hv _ _ _).mpr ⟨hjx n m, hr n hn' m⟩
  have hc (n : ℕ) : IsClosed (range (v n)) := by
    refine closed_row hu hp hnp n (v n) (fun m ↦ (hv _ _ _).mpr
      ⟨hjp n m, fun h ↦ h.2 (mem_iInter.mp hp _)⟩) fun z hz h ↦ ?_
    obtain ⟨i, hi⟩ := not_forall.mp (fun h' ↦ h (mem_iInter.mpr h'))
    exact (eventually_ge_atTop i).mono fun m hmi he ↦ ((hv n m z).mp he).2
      ⟨hz, fun h' ↦ hi (hm (hmi.trans (Nat.le_add_left _ _)) h')⟩
  have hne (n m : ℕ) : ∃ z, (v n m).toFun z ≠ true :=
    ⟨y n, fun he ↦ ((hv _ _ _).mp he).2
      ⟨hy n, fun h ↦ hyt n (hm (Nat.le_add_right _ _) h)⟩⟩
  have he (F : Finset X) : ∃ n ≥ r, ∃ m, ∀ z ∈ F, (v n m).toFun z = true := by
    have he' := (eventually_all_finite F.finite_toSet).mpr fun z _ ↦ hD z
    obtain ⟨n, hn', hF⟩ := ((eventually_ge_atTop r).and he').exists
    obtain ⟨m, hs⟩ := hcov n (insert p (insert x F))
    have hj' : j n m = m := hje n m (hs (by simp)) (hs (by simp))
    refine ⟨n, hn', m, fun z hz ↦ (hv _ _ _).mpr ⟨?_, hF z hz m⟩⟩
    rw [hj']
    exact hs (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hz))
  obtain ⟨a, b, g, ha, hg, ht⟩ := escape v x r hx hc hne he
  refine ⟨g.toFun ⁻¹' {true}, a, fun i ↦ j (a i) (b i),
    (isClopen_discrete _).preimage g.toContinuousMap.continuous, hg, ha, ?_⟩
  intro z hz
  exact (eventually_eq_of_tendsto ht z).mono fun i hi ↦
    ((hv _ _ _).mp (hi.trans (show g.toFun z = true from hz))).1

end TopologyByExample.PointwiseFunctionSpace
