import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-! Helper lemmas for 3.6.15. The idea: a convergent injective sequence in `βN` can be split by
Urysohn functions into infinitely many pairwise disjoint pieces `B j ⊆ ℕ` with `x (m j) ∈ cl(B j)`.
Extending the indicator of the odd pieces gives a continuous function on `βN` taking the values `0`
and `1` infinitely often along the sequence, which contradicts convergence. -/

/-- One step of the construction: given `D ⊆ ℕ` whose image has closure avoiding `p`, pick a late
index `m` with `x m` outside that closure and different from `p`, and a set `B ⊆ ℕ` disjoint from `D`
whose closure contains `x m` but not `p`. -/
private lemma exists_step_3_6_15 (x : ℕ → StoneCech ℕ) (p : StoneCech ℕ) (hx : Function.Injective x)
    (hlim : Filter.Tendsto x Filter.atTop (𝓝 p)) (D : Set ℕ) (N : ℕ)
    (hD : p ∉ closure (stoneCechUnit '' D)) :
    ∃ m, N ≤ m ∧ ∃ B : Set ℕ, x m ∈ closure (stoneCechUnit '' B) ∧ Disjoint B D ∧
      p ∉ closure (stoneCechUnit '' B) := by
  have hopen : IsOpen (closure (stoneCechUnit '' D))ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.1 (hlim.eventually (hopen.mem_nhds hD))
  obtain ⟨m, hmK, hmp⟩ : ∃ m, max K N ≤ m ∧ x m ≠ p := by
    by_cases h : x (max K N) = p
    · refine ⟨max K N + 1, by omega, fun h' => ?_⟩
      have := hx (h'.trans h.symm)
      omega
    · exact ⟨max K N, le_rfl, h⟩
  have hmN : N ≤ m := le_trans (le_max_right K N) hmK
  have hxm : x m ∉ closure (stoneCechUnit '' D) := hK m (le_trans (le_max_left K N) hmK)
  have hF : IsClosed (closure (stoneCechUnit '' D) ∪ {p}) := isClosed_closure.union isClosed_singleton
  have hdisj : Disjoint ({x m} : Set (StoneCech ℕ)) (closure (stoneCechUnit '' D) ∪ {p}) := by
    rw [Set.disjoint_singleton_left]
    rintro (h | h)
    · exact hxm h
    · exact hmp h
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton hF hdisj
  have hgx : g (x m) = 0 := hg0 (Set.mem_singleton _)
  have hgp : g p = 1 := hg1 (Or.inr (Set.mem_singleton _))
  have hgcl : ∀ z ∈ closure (stoneCechUnit '' D), g z = 1 := fun z hz => hg1 (Or.inl hz)
  refine ⟨m, hmN, {n : ℕ | g (stoneCechUnit n) < 1 / 2 ∧ n ∉ D}, ?_, ?_, ?_⟩
  · rw [mem_closure_iff]
    intro W hW hxW
    have hO : IsOpen (W ∩ {z | g z < 1 / 2} ∩ (closure (stoneCechUnit '' D))ᶜ) :=
      (hW.inter (isOpen_lt g.continuous continuous_const)).inter isClosed_closure.isOpen_compl
    have hxO : x m ∈ W ∩ {z | g z < 1 / 2} ∩ (closure (stoneCechUnit '' D))ᶜ :=
      ⟨⟨hxW, by show g (x m) < 1 / 2; rw [hgx]; norm_num⟩, hxm⟩
    obtain ⟨a, ha⟩ := denseRange_stoneCechUnit.exists_mem_open hO ⟨x m, hxO⟩
    refine ⟨stoneCechUnit a, ha.1.1, a, ⟨ha.1.2, fun haD => ha.2 (subset_closure ⟨a, haD, rfl⟩)⟩, rfl⟩
  · exact Set.disjoint_left.2 fun n hn hnD => hn.2 hnD
  · intro hp
    have hsub : stoneCechUnit '' {n : ℕ | g (stoneCechUnit n) < 1 / 2 ∧ n ∉ D} ⊆ {z | g z ≤ 1 / 2} := by
      rintro _ ⟨n, hn, rfl⟩
      exact hn.1.le
    have h := closure_minimal hsub (isClosed_le g.continuous continuous_const) hp
    have h' : g p ≤ 1 / 2 := h
    rw [hgp] at h'
    norm_num at h'

/-- The sequence of sets: by recursion, `D j` is the union of the sets chosen before stage `j`. -/
private lemma exists_seq_3_6_15 (x : ℕ → StoneCech ℕ) (p : StoneCech ℕ) (hx : Function.Injective x)
    (hlim : Filter.Tendsto x Filter.atTop (𝓝 p)) :
    ∃ (m : ℕ → ℕ) (B : ℕ → Set ℕ), (∀ j, j ≤ m j) ∧
      (∀ j, x (m j) ∈ closure (stoneCechUnit '' B j)) ∧
      (∀ i j, i < j → Disjoint (B i) (B j)) := by
  have key : ∀ (D : Set ℕ) (N : ℕ), ∃ (m : ℕ) (B : Set ℕ),
      p ∉ closure (stoneCechUnit '' D) →
        N ≤ m ∧ x m ∈ closure (stoneCechUnit '' B) ∧ Disjoint B D ∧
          p ∉ closure (stoneCechUnit '' B) := by
    intro D N
    by_cases hD : p ∈ closure (stoneCechUnit '' D)
    · exact ⟨0, ∅, fun h => absurd hD h⟩
    · obtain ⟨m, hm, B, h1, h2, h3⟩ := exists_step_3_6_15 x p hx hlim D N hD
      exact ⟨m, B, fun _ => ⟨hm, h1, h2, h3⟩⟩
  choose Mf Bf hspec using key
  obtain ⟨D, hD0, hDs⟩ : ∃ D : ℕ → Set ℕ, D 0 = ∅ ∧ ∀ j, D (j + 1) = D j ∪ Bf (D j) j :=
    ⟨fun j => Nat.rec (motive := fun _ => Set ℕ) ∅ (fun k Dk => Dk ∪ Bf Dk k) j, rfl, fun j => rfl⟩
  have hinv : ∀ j, p ∉ closure (stoneCechUnit '' D j) := by
    intro j
    induction j with
    | zero => rw [hD0, Set.image_empty, closure_empty]; exact Set.notMem_empty p
    | succ j ih =>
      rw [hDs, Set.image_union, closure_union]
      rintro (h | h)
      · exact ih h
      · exact (hspec (D j) j ih).2.2.2 h
  have hmono : Monotone D := monotone_nat_of_le_succ fun k => by
    rw [hDs]; exact Set.subset_union_left
  refine ⟨fun j => Mf (D j) j, fun j => Bf (D j) j, fun j => (hspec (D j) j (hinv j)).1,
    fun j => (hspec (D j) j (hinv j)).2.1, ?_⟩
  intro i j hij
  have hBD : Bf (D i) i ⊆ D j := by
    have h1 : Bf (D i) i ⊆ D (i + 1) := by
      rw [hDs]; exact Set.subset_union_right
    exact h1.trans (hmono (Nat.succ_le_of_lt hij))
  exact (Disjoint.mono_right hBD (hspec (D j) j (hinv j)).2.2.1).symm

/-- No injective sequence in `βN` converges. -/
private theorem not_exists_injective_tendsto_aux_3_6_15 :
    ¬ ∃ (x : ℕ → StoneCech ℕ) (p : StoneCech ℕ),
      Function.Injective x ∧ Filter.Tendsto x Filter.atTop (𝓝 p) := by
  rintro ⟨x, p, hx, hlim⟩
  obtain ⟨m, B, hm, hxB, hdisj⟩ := exists_seq_3_6_15 x p hx hlim
  let T : Set ℕ := {n | ∃ j, Odd j ∧ n ∈ B j}
  let h : ℕ → unitInterval := T.indicator fun _ => 1
  have hh : Continuous h := continuous_of_discreteTopology
  let H := stoneCechExtend hh
  have hHc : Continuous H := continuous_stoneCechExtend hh
  have hHu : ∀ n, H (stoneCechUnit n) = h n := fun n => stoneCechExtend_stoneCechUnit hh n
  have hOd : ∀ j, Odd j → H (x (m j)) = 1 := by
    intro j hj
    have hcl : closure (stoneCechUnit '' B j) ⊆ {z | H z = 1} := by
      apply closure_minimal _ (isClosed_eq hHc continuous_const)
      rintro _ ⟨n, hn, rfl⟩
      show H (stoneCechUnit n) = 1
      rw [hHu]
      exact Set.indicator_of_mem (show n ∈ T from ⟨j, hj, hn⟩) (fun _ => (1 : unitInterval))
    exact hcl (hxB j)
  have hEv : ∀ j, Even j → H (x (m j)) = 0 := by
    intro j hj
    have hcl : closure (stoneCechUnit '' B j) ⊆ {z | H z = 0} := by
      apply closure_minimal _ (isClosed_eq hHc continuous_const)
      rintro _ ⟨n, hn, rfl⟩
      show H (stoneCechUnit n) = 0
      rw [hHu]
      have hnT : n ∉ T := by
        rintro ⟨i, hi, hni⟩
        have hij : i ≠ j := by
          rintro rfl
          exact (Nat.not_even_iff_odd.2 hi) hj
        rcases lt_or_gt_of_ne hij with hlt | hlt
        · exact Set.disjoint_left.1 (hdisj i j hlt) hni hn
        · exact Set.disjoint_left.1 (hdisj j i hlt) hn hni
      exact Set.indicator_of_notMem hnT (fun _ => (1 : unitInterval))
    exact hcl (hxB j)
  have hconv : Filter.Tendsto (fun n => H (x n)) Filter.atTop (𝓝 (H p)) :=
    (hHc.tendsto p).comp hlim
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hconv (1 / 2) (by norm_num)
  have h1 : dist (H (x (m (2 * N)))) (H p) < 1 / 2 :=
    hN _ (le_trans (by omega) (le_trans (hm (2 * N)) le_rfl))
  have h2 : dist (H (x (m (2 * N + 1)))) (H p) < 1 / 2 :=
    hN _ (le_trans (by omega) (le_trans (hm (2 * N + 1)) le_rfl))
  rw [hEv (2 * N) ⟨N, by omega⟩, Subtype.dist_eq, Real.dist_eq] at h1
  rw [hOd (2 * N + 1) ⟨N, rfl⟩, Subtype.dist_eq, Real.dist_eq] at h2
  have k0 : ((0 : unitInterval) : ℝ) = 0 := rfl
  have k1 : ((1 : unitInterval) : ℝ) = 1 := rfl
  obtain ⟨a1, a2⟩ := abs_lt.1 h1
  obtain ⟨b1, b2⟩ := abs_lt.1 h2
  linarith

/-- The point `some d` of `A(ℵ₀)`. -/
private def aSome (d : DiscreteSpace Cardinal.aleph0.{0}) : ASpace Cardinal.aleph0.{0} := some d

/-- The accumulation point `none` of `A(ℵ₀)`. -/
private def aNone : ASpace Cardinal.aleph0.{0} := none

/-- Engelking 3.6.15 (first claim). No subspace of `βN` is homeomorphic to the convergent sequence
`A(ℵ₀)`. Here `βN` is `StoneCech ℕ`, the Čech–Stone compactification of the discrete space `ℕ`, and
`A(ℵ₀)` is `ASpace Cardinal.aleph0` from the glossary. -/
theorem not_exists_subspace_homeomorphic_aSpace_aleph0_stoneCech_nat :
    ¬ ∃ S : Set (StoneCech ℕ), Nonempty (ASpace Cardinal.aleph0.{0} ≃ₜ ↥S) := by
  rintro ⟨S, ⟨e⟩⟩
  obtain ⟨f⟩ : Nonempty (ℕ ≃ DiscreteSpace Cardinal.aleph0.{0}) := by
    apply Cardinal.eq.1
    simp [DiscreteSpace, Cardinal.mk_out]
  have hinj : Function.Injective (fun n => (aSome (f n))) :=
    fun a b hab => f.injective (Option.some_injective _ hab)
  have hT : Filter.Tendsto (fun n => (aSome (f n)))
      Filter.atTop (𝓝 aNone) := by
    rw [tendsto_nhds]
    intro U hU hnone
    have hfin : Uᶜ.Finite := by
      rcases (isOpen_aSpace_iff _ U).1 hU with h | h
      · exact absurd hnone h
      · exact h
    have hS : ((fun n => (aSome (f n))) ⁻¹' Uᶜ).Finite :=
      Set.Finite.preimage (hinj.injOn) hfin
    obtain ⟨K, hK⟩ := hS.bddAbove
    refine Filter.eventually_atTop.2 ⟨K + 1, fun n hn => ?_⟩
    by_contra hnU
    have hle : n ≤ K := hK (show n ∈ (fun n => (aSome (f n))) ⁻¹' Uᶜ from hnU)
    omega
  have hx : Function.Injective (fun n => ((e (some (f n))) : StoneCech ℕ)) := by
    intro a b hab
    exact f.injective (Option.some_injective _ (e.injective (Subtype.ext hab)))
  exact not_exists_injective_tendsto_aux_3_6_15 ⟨fun n => ((e (some (f n))) : StoneCech ℕ),
    ((e aNone) : StoneCech ℕ), hx, (continuous_subtype_val.tendsto _).comp
      ((e.continuous.tendsto aNone).comp hT)⟩

/-- Engelking 3.6.15 (second claim, the reformulation in the book). In `βN` there is no sequence of
pairwise distinct points that converges to a point. -/
theorem not_exists_injective_tendsto_stoneCech_nat :
    ¬ ∃ (x : ℕ → StoneCech ℕ) (p : StoneCech ℕ),
      Function.Injective x ∧ Filter.Tendsto x Filter.atTop (𝓝 p) :=
  not_exists_injective_tendsto_aux_3_6_15

end Engelking
