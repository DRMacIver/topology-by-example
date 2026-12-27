/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A closed sequence-covering map onto the sequential fan

The space `X` consists of isolated points `(i, j, m)`, points `x k` whose neighbourhoods contain
almost all points of each of the finitely many columns `(i, j)` with `i + j = k`, and points `w i`
whose neighbourhoods contain all `(i, j, m)` with `j` and `m` large. It is countable, Hausdorff and
first countable. The map that sends `(i, j, m)` to the point `(i, m)` of the sequential fan and the
other points to its vertex is closed and sequence-covering. Every countable base system is a
`σ`-point-discrete `sn`-network of `X`, but the fan has no `σ`-point-discrete `sn`-network,
as the members at the vertex would form a countable family. The space `X` is not regular.

This answers Question 5.6 in the survey of S. Lin and J. Zhang on point-countable covers, where no
regularity is assumed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedOntoFan

open SpmAndArxivSurveys

/-- The points of the domain. -/
private inductive X : Type
  | p (i j m : ℕ)
  | x (k : ℕ)
  | w (i : ℕ)

/-- Basic neighbourhoods. -/
private def V (n : ℕ) : X → Set X
  | .p i j m => {.p i j m}
  | .x k => {z | z = .x k ∨ ∃ i j m, z = .p i j m ∧ i + j = k ∧ n ≤ m}
  | .w i => {z | z = .w i ∨ ∃ j m, z = .p i j m ∧ n ≤ j ∧ n ≤ m}

private def S : NbhdSystem X where
  g := V
  self n z := by
    cases z
    exacts [rfl, .inl rfl, .inl rfl]
  anti z a b h := by
    cases z with
    | p i j m => exact subset_rfl
    | x k =>
      rintro z (hz | ⟨i, j, m, hz, hk, hm⟩)
      exacts [.inl hz, .inr ⟨i, j, m, hz, hk, h.trans hm⟩]
    | w i =>
      rintro z (hz | ⟨j, m, hz, hj, hm⟩)
      exacts [.inl hz, .inr ⟨j, m, hz, h.trans hj, h.trans hm⟩]
  nbhd n z y hy := by
    cases z with
    | p i j m =>
      obtain rfl : y = .p i j m := hy
      exact ⟨n, subset_rfl⟩
    | x k =>
      rcases hy with rfl | ⟨i, j, m, rfl, hk, hm⟩
      · exact ⟨n, subset_rfl⟩
      · exact ⟨0, singleton_subset_iff.mpr (.inr ⟨i, j, m, rfl, hk, hm⟩)⟩
    | w i =>
      rcases hy with rfl | ⟨j, m, rfl, hj, hm⟩
      · exact ⟨n, subset_rfl⟩
      · exact ⟨0, singleton_subset_iff.mpr (.inr ⟨j, m, rfl, hj, hm⟩)⟩

private instance : TopologicalSpace X := S.topology
private instance : S.Compatible := ⟨rfl⟩

private instance : Countable X := by
  let c : X → ℕ × ℕ × ℕ × ℕ
    | .p i j m => (0, i, j, m)
    | .x k => (1, k, 0, 0)
    | .w i => (2, i, 0, 0)
  refine Function.Injective.countable (f := c) fun a b h ↦ ?_
  cases a <;> cases b <;> simp_all [c]

private instance : T1Space X := by
  refine S.t1Space fun z y hzy ↦ ?_
  cases y with
  | x k =>
    refine ⟨0, fun h ↦ ?_⟩
    cases z with
    | p => exact absurd h (by simp [S, V])
    | x =>
      rcases h with h | ⟨_, _, _, h, _⟩
      exacts [hzy h.symm, absurd h (by simp)]
    | w => exact absurd h (by simp [S, V])
  | w k =>
    refine ⟨0, fun h ↦ ?_⟩
    cases z with
    | p => exact absurd h (by simp [S, V])
    | x => exact absurd h (by simp [S, V])
    | w =>
      rcases h with h | ⟨_, _, h, _⟩
      exacts [hzy h.symm, absurd h (by simp)]
  | p i j m =>
    refine ⟨m + 1, fun h ↦ ?_⟩
    cases z with
    | p => exact hzy (Eq.symm h)
    | x =>
      rcases h with h | ⟨i', j', m', h, -, hm⟩
      · exact absurd h (by simp)
      · cases h
        omega
    | w =>
      rcases h with h | ⟨j', m', h, -, hm⟩
      · exact absurd h (by simp)
      · cases h
        omega

/-- The points of the sequential fan. -/
private inductive Y : Type
  | inf
  | q (i m : ℕ)

/-- The topology of the sequential fan. -/
private instance : TopologicalSpace Y where
  IsOpen U := Y.inf ∈ U → ∃ φ : ℕ → ℕ, ∀ i m, φ i ≤ m → Y.q i m ∈ U
  isOpen_univ := fun _ ↦ ⟨0, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter U W hU hW h := by
    obtain ⟨φ, hφ⟩ := hU h.1
    obtain ⟨ψ, hψ⟩ := hW h.2
    exact ⟨fun i ↦ max (φ i) (ψ i), fun i m hm ↦
      ⟨hφ i m ((le_max_left _ _).trans hm), hψ i m ((le_max_right _ _).trans hm)⟩⟩
  isOpen_sUnion F hF := by
    rintro ⟨U, hU, h⟩
    obtain ⟨φ, hφ⟩ := hF U hU h
    exact ⟨φ, fun i m hm ↦ ⟨U, hU, hφ i m hm⟩⟩

private theorem isOpen_iff {U : Set Y} :
    IsOpen U ↔ (Y.inf ∈ U → ∃ φ : ℕ → ℕ, ∀ i m, φ i ≤ m → Y.q i m ∈ U) := Iff.rfl

private theorem isOpen_some (i m : ℕ) : IsOpen {Y.q i m} :=
  isOpen_iff.mpr fun h ↦ absurd h (by simp)

private theorem tendsto_column (i : ℕ) : Tendsto (fun m ↦ Y.q i m) atTop (𝓝 .inf) := by
  refine tendsto_nhds.mpr fun U hU h ↦ ?_
  obtain ⟨φ, hφ⟩ := isOpen_iff.mp hU h
  exact eventually_atTop.mpr ⟨φ i, fun m hm ↦ hφ i m hm⟩

/-- The map onto the fan. -/
private def f : X → Y
  | .p i _ m => Y.q i m
  | .x _ => .inf
  | .w _ => .inf

private theorem continuous_f : Continuous f := by
  refine continuous_def.mpr fun U hU ↦ S.isOpen_iff.mpr fun z hz ↦ ?_
  cases z with
  | p i j m => exact ⟨0, singleton_subset_iff.mpr hz⟩
  | x k =>
    obtain ⟨φ, hφ⟩ := isOpen_iff.mp hU hz
    refine ⟨(Finset.range (k + 1)).sup φ, ?_⟩
    rintro _ (rfl | ⟨i, j, m, rfl, hk, hm⟩)
    · exact hz
    · exact hφ i m ((Finset.le_sup (f := φ) (Finset.mem_range.mpr (by omega))).trans hm)
  | w i =>
    obtain ⟨φ, hφ⟩ := isOpen_iff.mp hU hz
    refine ⟨φ i, ?_⟩
    rintro _ (rfl | ⟨j, m, rfl, -, hm⟩)
    exacts [hz, hφ i m hm]

private theorem isClosedMap_f : IsClosedMap f := by
  intro F hF
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun hn ↦ ?_)
  have hx (k : ℕ) : X.x k ∈ Fᶜ := fun h ↦ hn ⟨_, h, rfl⟩
  have hw (i : ℕ) : X.w i ∈ Fᶜ := fun h ↦ hn ⟨_, h, rfl⟩
  choose a ha using fun k ↦ S.isOpen_iff.mp hF.isOpen_compl _ (hx k)
  choose b hb using fun i ↦ S.isOpen_iff.mp hF.isOpen_compl _ (hw i)
  refine ⟨fun i ↦ max (b i) ((Finset.range (b i)).sup fun j ↦ a (i + j)), fun i m hm ↦ ?_⟩
  rintro ⟨z, hz, hfz⟩
  cases z with
  | x k => exact absurd hfz (by simp [f])
  | w k => exact absurd hfz (by simp [f])
  | p i' j m' =>
    obtain ⟨rfl, rfl⟩ : i' = i ∧ m' = m := by simpa [f] using hfz
    by_cases hj : b i' ≤ j
    · exact hb i' (.inr ⟨j, m', rfl, hj, (le_max_left _ _).trans hm⟩) hz
    · refine ha (i' + j) (.inr ⟨i', j, m', rfl, rfl, ?_⟩) hz
      exact (Finset.le_sup (f := fun j ↦ a (i' + j)) (Finset.mem_range.mpr (not_le.mp hj))).trans
        ((le_max_right _ _).trans hm)

/-- A convergent sequence meets only finitely many columns. -/
private theorem exists_bound {y : ℕ → Y} (hy : Tendsto y atTop (𝓝 .inf)) :
    ∃ k, ∀ j i m, y j = Y.q i m → i ≤ k := by
  by_contra! H
  choose J I M hJ hI using H
  have ho : IsOpen (range fun k ↦ y (J k))ᶜ := by
    refine isOpen_iff.mpr fun _ ↦ ⟨fun i ↦ (Finset.range i).sup M + 1, fun i m hm ↦ ?_⟩
    rintro ⟨k, hk⟩
    obtain ⟨rfl, rfl⟩ : I k = i ∧ M k = m := by simpa [hJ k] using hk
    have := Finset.le_sup (f := M) (Finset.mem_range.mpr (hI k))
    dsimp only at hm
    omega
  have hn : Y.inf ∈ (range fun k ↦ y (J k))ᶜ := by
    rintro ⟨k, hk⟩
    exact absurd ((hJ k).symm.trans hk) (by simp)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hy (ho.mem_nhds hn))
  let c : Y → ℕ := fun
    | .inf => 0
    | .q i _ => i
  let K := (Finset.range N).sup fun j ↦ c (y j)
  have h1 : J K < N := by
    by_contra h
    exact hN (J K) (not_lt.mp h) ⟨K, rfl⟩
  have h2 : c (y (J K)) ≤ K := Finset.le_sup (f := fun j ↦ c (y j)) (Finset.mem_range.mpr h1)
  have h3 : c (y (J K)) = I K := by rw [hJ K]
  exact absurd (hI K) (by omega)

/-- The preimages near the point `x k`. -/
private def lift (k : ℕ) : Y → X
  | .inf => .x k
  | .q i m => .p i (k - i) m

private theorem f_lift (k : ℕ) (z : Y) : f (lift k z) = z := by
  cases z <;> rfl

private theorem sequenceCovering_f : IsSequenceCoveringMap f := by
  refine ⟨continuous_f, fun z ↦ ⟨lift 0 z, f_lift 0 z⟩, fun y z hy ↦ ?_⟩
  rcases z with _ | ⟨i₀, m₀⟩
  · obtain ⟨k, hk⟩ := exists_bound hy
    refine ⟨fun n ↦ lift k (y n), .x k, (S.hasBasis _).tendsto_right_iff.mpr fun n _ ↦ ?_, rfl,
      fun n ↦ f_lift k _⟩
    have ho : IsOpen {z : Y | ∀ i m, z = Y.q i m → n ≤ m} := by
      refine isOpen_iff.mpr fun _ ↦ ⟨fun _ ↦ n, fun i m hm i' m' h ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ : i = i' ∧ m = m' := by simpa using h
      exact hm
    filter_upwards [hy (ho.mem_nhds fun i m h ↦ absurd h (by simp))] with l hl
    rcases hz : y l with _ | ⟨i, m⟩
    · exact .inl rfl
    · exact .inr ⟨i, k - i, m, rfl, Nat.add_sub_cancel' (hk l i m hz), hl i m hz⟩
  · refine ⟨fun n ↦ lift 0 (y n), lift 0 (.q i₀ m₀), ?_, f_lift 0 _, fun n ↦ f_lift 0 _⟩
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hy ((isOpen_some i₀ m₀).mem_nhds rfl)] with n hn
    exact congrArg (lift 0) (Eq.symm hn)

private theorem exists_network :
    ∃ ℬ : X → Set (Set X), IsSnNetwork ℬ ∧ IsSigmaPointDiscrete (⋃ x, ℬ x) := by
  refine ⟨fun z ↦ range fun n ↦ V n z, ⟨fun z ↦ ⟨range_nonempty _, ?_, ?_⟩, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact S.self n z
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact ⟨_, ⟨max a b, rfl⟩, subset_inter (S.anti z (le_max_left a b))
      (S.anti z (le_max_right a b))⟩
  · rintro z _ ⟨n, rfl⟩ s hs
    exact hs (S.mem_nhds n z)
  · intro z U hU hz
    obtain ⟨n, hn⟩ := S.isOpen_iff.mp hU z hz
    exact ⟨_, ⟨n, rfl⟩, hn⟩
  · have hc : (⋃ z : X, range fun n ↦ V n z).Countable := countable_iUnion fun z ↦ countable_range _
    have hne : (⋃ z : X, range fun n ↦ V n z).Nonempty :=
      ⟨_, mem_iUnion.mpr ⟨.x 0, 0, rfl⟩⟩
    obtain ⟨e, he⟩ := hc.exists_eq_range hne
    refine ⟨fun n ↦ {e n}, by rw [he, iUnion_singleton_eq_range], fun n q _ ↦ ?_⟩
    have hs : (range q).Subsingleton := by
      rintro _ ⟨P, rfl⟩ _ ⟨Q, rfl⟩
      exact congrArg q (Subtype.ext ((mem_singleton_iff.mp P.property.1).trans
        (mem_singleton_iff.mp Q.property.1).symm))
    exact ⟨hs.isClosed, hs.isDiscrete⟩

/-- A point-discrete family contains only finitely many sequential neighbourhoods of the vertex. -/
private theorem finite_of_pointDiscrete {ℱ : Set (Set Y)} (hℱ : IsPointDiscreteFamily ℱ) :
    {C ∈ ℱ | ∀ᶠ m in atTop, Y.q 0 m ∈ C}.Finite := by
  classical
  by_contra hinf
  let e := (show {C ∈ ℱ | ∀ᶠ m in atTop, Y.q 0 m ∈ C}.Infinite from hinf).natEmbedding
  choose μ hμ hμC using fun j ↦ ((e j).property.2.and (eventually_ge_atTop j)).exists.imp
    fun _ h ↦ And.intro h.2 h.1
  have hne (P : ↥(ℱ \ {∅})) : P.val.Nonempty := ne_empty_iff_nonempty.mp P.property.2
  let q : ↥(ℱ \ {∅}) → Y := fun P ↦
    if h : ∃ j, (e j).val = P.val then Y.q 0 (μ h.choose) else (hne P).some
  have hq (P) : q P ∈ P.val := by
    by_cases h : ∃ j, (e j).val = P.val
    · have h1 : q P = Y.q 0 (μ h.choose) := dite_eq_left h
      have h2 := hμC h.choose
      rw [h.choose_spec] at h2
      rwa [h1]
    · have h1 : q P = (hne P).some := dite_eq_right h
      rw [h1]
      exact (hne P).some_mem
  obtain ⟨hcl, hd⟩ := hℱ q hq
  have hmem (j : ℕ) : Y.q 0 (μ j) ∈ range q := by
    have hP : (e j).val ∈ ℱ \ {∅} := ⟨(e j).property.1, ne_empty_iff_nonempty.mpr ⟨_, hμC j⟩⟩
    have h : ∃ j', (e j').val = (e j).val := ⟨j, rfl⟩
    refine ⟨⟨_, hP⟩, ?_⟩
    have h1 : q ⟨_, hP⟩ = Y.q 0 (μ h.choose) := dite_eq_left h
    rw [h1, e.injective (Subtype.ext h.choose_spec)]
  have ht : Tendsto (fun j ↦ Y.q 0 (μ j)) atTop (𝓝 .inf) :=
    (tendsto_column 0).comp (tendsto_atTop_mono hμ tendsto_id)
  have hv : Y.inf ∈ range q := hcl.mem_of_tendsto ht (.of_forall hmem)
  obtain ⟨U, hU, hUq⟩ := isOpen_inter_eq_singleton_of_mem_discrete hd hv
  have hvU : Y.inf ∈ U := (hUq.ge rfl).1
  obtain ⟨j, hj⟩ := (ht.eventually (hU.mem_nhds hvU)).exists
  exact absurd (hUq.le ⟨hj, hmem j⟩ : Y.q 0 (μ j) = Y.inf) (by simp)

/-- A sequence-covering closed map need not preserve `σ`-point-discrete `sn`-networks. -/
public theorem op4656 : ¬ LinZhangSeqCoveringClosedPreservesSigmaPointDiscreteSn := by
  intro H
  obtain ⟨𝒞, ⟨h1, h2, h3⟩, ℱ, hℱ, hd⟩ := H X Y f sequenceCovering_f isClosedMap_f exists_network
  have hc : (𝒞 .inf).Countable := by
    refine (countable_iUnion fun n ↦ (finite_of_pointDiscrete (hd n)).countable).mono
      fun C hC ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hℱ.le (mem_iUnion.mpr ⟨.inf, hC⟩))
    exact mem_iUnion.mpr ⟨n, hn, h2 .inf C hC _ (tendsto_column 0)⟩
  obtain ⟨C, hC⟩ := hc.exists_eq_range (h1 .inf).1
  choose μ hμ using fun j ↦ (h2 .inf (C j) (hC ▸ mem_range_self j) _ (tendsto_column j)).exists
  have ho : IsOpen (range fun j ↦ Y.q j (μ j))ᶜ := by
    refine isOpen_iff.mpr fun _ ↦ ⟨fun i ↦ μ i + 1, fun i m hm ↦ ?_⟩
    rintro ⟨j, hj⟩
    obtain ⟨rfl, rfl⟩ : j = i ∧ μ j = m := by simpa using hj
    dsimp only at hm
    omega
  obtain ⟨D, hD, hDs⟩ := h3 .inf _ ho (by rintro ⟨j, hj⟩; exact absurd hj (by simp))
  obtain ⟨j, rfl⟩ := hC.le hD
  exact hDs (hμ j) ⟨j, rfl⟩

end TopologyByExample.OpenProblems.Resolved.ClosedOntoFan
