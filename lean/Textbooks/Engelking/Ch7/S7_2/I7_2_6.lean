import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_4
import Engelking.Ch7.S7_1.I7_1_5
import Engelking.Ch7.S7_1.I7_1_7
import Engelking.Ch7.S7_1.I7_1_D_dim_homeo
import Engelking.Ch7.S7_2.I7_2_1
open Set Topology
namespace Engelking

universe u

/-- A functionally closed set is closed. -/
private theorem i726_isClosed_of_fc {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- A functionally open set is open. -/
private theorem i726_isOpen_of_fo {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  have h' : IsClosed Aᶜ := i726_isClosed_of_fc h
  have h2 : IsOpen Aᶜᶜ := isOpen_compl_iff.2 h'
  rwa [compl_compl] at h2

/-- A closed subspace of a normal space is normal. -/
private theorem i726_normal_closed_sub {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {A : Set X} (hA : IsClosed A) : IsNormalSpace ↥A := by
  obtain ⟨_, _⟩ := isNormalSpace_iff.1 hX
  exact isNormalSpace_iff.2 ⟨inferInstance, hA.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- A normal space is Tychonoff. -/
private theorem i726_tychonoff_of_normal {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsTychonoff X := by
  obtain ⟨hT1, _⟩ := isNormalSpace_iff.1 hX
  exact isTychonoff_iff.2 ⟨hT1, inferInstance⟩

/-- A normal space of covering dimension at most `-1` is empty. -/
private theorem i726_isEmpty_of_dim_le_neg_one {Y : Type u} [TopologicalSpace Y] (hY : IsNormalSpace Y)
    (h : dim Y ≤ ((-1 : ℤ) : WithTop ℤ)) : IsEmpty Y := by
  have hT := tfae_dim_le_of_isNormalSpace hY (-1) le_rfl
  have hcov : IsOpenCover (fun _ : Fin 1 => (univ : Set Y)) :=
    ⟨by unfold IsCover; exact Set.iUnion_const _, fun _ => isOpen_univ⟩
  have hiff := hT.out 1 2
  obtain ⟨m, V, hV, -, hord⟩ := hiff.1 h 1 _ hcov
  refine ⟨fun y => ?_⟩
  have hy : y ∈ ⋃ j, V j := by rw [hV.1]; exact Set.mem_univ y
  obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hy
  have h0 : V j = ∅ := by
    have := hord {j} (by simp)
    simpa using this
  rw [h0] at hj
  simp at hj

/-- The order bound `-1 ≤ m` is satisfied by the constant empty family. -/
private theorem i726_orderLE_empty {X : Type u} [TopologicalSpace X] {S : Type*} (m : ℤ) (hm : -1 ≤ m) :
    OrderLE (fun _ : S => (∅ : Set X)) m := by
  intro T hT
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hne : T.Nonempty := Finset.card_pos.1 (by omega)
  obtain ⟨s, hs⟩ := hne
  simpa using Set.mem_iInter₂.1 hx s hs

open scoped Classical in
/-- Under an order bound `≤ m` the number of members containing a point is at most `m + 1`. -/
private theorem i726_card_le_of_orderLE {X : Type u} [TopologicalSpace X] {ι : Type*} [Fintype ι]
    (A : ι → Set X) (m : ℤ) (hm : -1 ≤ m) (hA : OrderLE A m) (x : X) :
    ((Finset.univ.filter (fun s => x ∈ A s)).card : ℤ) ≤ m + 1 := by
  classical
  by_contra hc
  rw [not_le] at hc
  obtain ⟨N, hN⟩ : ∃ N : ℕ, (N : ℤ) = m + 2 := ⟨(m + 2).toNat, Int.toNat_of_nonneg (by omega)⟩
  obtain ⟨T, hTsub, hTc⟩ := Finset.exists_subset_card_eq (s := Finset.univ.filter (fun s => x ∈ A s))
    (n := N) (by omega)
  have hx : x ∈ ⋂ s ∈ T, A s := Set.mem_iInter₂.2 fun s hs => (Finset.mem_filter.1 (hTsub hs)).2
  have hTe := hA T (by omega)
  rw [hTe] at hx
  simp at hx

open scoped Classical in
/-- Counting criterion: if every point lies in at most `m + 1` members, the order is at most `m`. -/
private theorem i726_orderLE_of_count {X : Type u} [TopologicalSpace X] {ι : Type*} [Fintype ι]
    (A : ι → Set X) (m : ℤ) (h : ∀ x : X, ((Finset.univ.filter (fun s => x ∈ A s)).card : ℤ) ≤ m + 1) :
    OrderLE A m := by
  classical
  intro T hT
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hsub : T ⊆ Finset.univ.filter (fun s => x ∈ A s) := fun s hs =>
    Finset.mem_filter.2 ⟨Finset.mem_univ _, Set.mem_iInter₂.1 hx s hs⟩
  have h1 := Finset.card_le_card hsub
  have h2 := h x
  omega

/-- Swelling with closures inside `U`: closed sets `K` inside open `U` with order `≤ m` admit
open `V` with `K ⊆ V`, `cl V ⊆ U` and order of the closures `≤ m`. -/
private theorem i726_swell_order {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ}
    (U K : Fin k → Set X) (hUo : ∀ i, IsOpen (U i)) (hKc : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) {m : ℤ} (hord : OrderLE K m) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, K i ⊆ V i) ∧ (∀ i, closure (V i) ⊆ U i) ∧
      OrderLE (fun i => closure (V i)) m := by
  obtain ⟨V', hV'sw, hV'fo, hV'cl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX K U hKc hUo hKU
  have hV'o : ∀ i, IsOpen (V' i) := fun i => i726_isOpen_of_fo (hV'fo i)
  have hKV' : ∀ i, K i ⊆ V' i := hV'sw.1
  obtain ⟨V'', hV''sw, hV''fo, hV''cl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX K V' hKc hV'o hKV'
  refine ⟨V'', fun i => i726_isOpen_of_fo (hV''fo i), hV''sw.1, fun i => ?_, ?_⟩
  · exact (hV''cl i).trans (subset_closure.trans (hV'cl i))
  · intro S hS
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hx' : x ∈ ⋂ s ∈ S, V' s :=
      Set.mem_iInter₂.2 fun s hs => hV''cl s (Set.mem_iInter₂.1 hx s hs)
    have hV'e : ⋂ s ∈ S, V' s = ∅ := (hV'sw.2 S).1 (hord S hS)
    rw [hV'e] at hx'
    simp at hx'

/-- Closed cover of a closed set `F` of small dimension by closed sets `K i ⊆ U i` of order `≤ m`. -/
private theorem i726_closed_cover_of_dim {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {k : ℕ} (U : Fin k → Set X) (hU : IsOpenCover U) (F : Set X) (hFc : IsClosed F) (m : ℕ)
    (hdim : dim ↥F ≤ ((m : ℤ) : WithTop ℤ)) :
    ∃ K : Fin k → Set X, (∀ i, IsClosed (K i)) ∧ (∀ i, K i ⊆ U i) ∧ F ⊆ ⋃ i, K i ∧
      OrderLE K (m : ℤ) := by
  have hFn := i726_normal_closed_sub hX hFc
  have hT := tfae_dim_le_of_isNormalSpace hFn (m : ℤ) (by omega)
  have hUc : IsOpenCover (fun i => Subtype.val ⁻¹' U i : Fin k → Set ↥F) := by
    refine ⟨?_, fun i => (hU.2 i).preimage continuous_subtype_val⟩
    refine Set.eq_univ_of_forall fun y => ?_
    have hy : (y : X) ∈ ⋃ i, U i := by rw [hU.1]; exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hy
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  have hiff := hT.out 1 4
  obtain ⟨K', hK'sh, hK'c, hK'ord⟩ := hiff.1 hdim k _ hUc
  refine ⟨fun i => Subtype.val '' K' i, fun i => hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hK'c i),
    ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨y, hy, rfl⟩ := hx
    exact hK'sh.2 i hy
  · intro x hx
    have hyc : (⟨x, hx⟩ : ↥F) ∈ ⋃ i, K' i := by rw [hK'sh.1]; exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hyc
    exact Set.mem_iUnion.2 ⟨i, ⟨_, hi, rfl⟩⟩
  · intro S hS
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hSne : 0 < S.card := by omega
    obtain ⟨i0, hi0⟩ := Finset.card_pos.1 hSne
    obtain ⟨y, -, rfl⟩ := Set.mem_iInter₂.1 hx i0 hi0
    have hyall : y ∈ ⋂ s ∈ S, K' s := Set.mem_iInter₂.2 fun s hs => by
      obtain ⟨z, hz, hzy⟩ := Set.mem_iInter₂.1 hx s hs
      have : z = y := Subtype.ext hzy
      exact this ▸ hz
    rw [hK'ord S hS] at hyall
    simp at hyall

/-- Sum of closed frontiers: a finite union of closed sets of dimension `≤ m` has dimension `≤ m`. -/
private theorem i726_dim_le_of_frontier_union {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {k : ℕ} (hk : 0 < k) (W : Fin k → Set X) (m : ℕ)
    (hWdim : ∀ i, dim ↥(frontier (W i)) ≤ ((m : ℤ) : WithTop ℤ)) :
    dim ↥(⋃ i, frontier (W i)) ≤ ((m : ℤ) : WithTop ℤ) := by
  have hFc : IsClosed (⋃ i, frontier (W i)) := isClosed_iUnion_of_finite fun i => isClosed_frontier
  have hFn := i726_normal_closed_sub hX hFc
  obtain ⟨idx, hidx_def⟩ : ∃ idx : ℕ → Fin k, ∀ j, ((idx j : Fin k) : ℕ) = j % k :=
    ⟨fun j => ⟨j % k, Nat.mod_lt _ hk⟩, fun _ => rfl⟩
  have hidx : ∀ i : Fin k, idx i = i := fun i => Fin.ext (by rw [hidx_def, Nat.mod_eq_of_lt i.2])
  let G : ℕ → Set ↥(⋃ i, frontier (W i)) := fun j => Subtype.val ⁻¹' frontier (W (idx j))
  have hGc : ∀ j, IsClosed (G j) := fun j => isClosed_frontier.preimage continuous_subtype_val
  have hGcov : IsClosedCover G := by
    refine ⟨?_, hGc⟩
    refine Set.eq_univ_of_forall fun y => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 y.2
    refine Set.mem_iUnion.2 ⟨(i : ℕ), ?_⟩
    show y.1 ∈ frontier (W (idx (i : ℕ)))
    rw [hidx i]
    exact hi
  have hGdim : ∀ j, dim ↥(G j) ≤ ((m : ℤ) : WithTop ℤ) := by
    intro j
    have hS : frontier (W (idx j)) ⊆ ⋃ i, frontier (W i) := fun x hx => Set.mem_iUnion.2 ⟨idx j, hx⟩
    let e : ↥(G j) ≃ₜ ↥(frontier (W (idx j))) :=
      { toFun := fun p => ⟨p.1.1, p.2⟩
        invFun := fun q => ⟨⟨q.1, hS q.2⟩, q.2⟩
        left_inv := fun p => rfl
        right_inv := fun q => rfl
        continuous_toFun := (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
        continuous_invFun := (continuous_subtype_val.subtype_mk _).subtype_mk _ }
    have heq : dim ↥(G j) = dim ↥(frontier (W (idx j))) :=
      dim_eq_of_homeomorphic (i726_tychonoff_of_normal (i726_normal_closed_sub hFn (hGc j)))
        (i726_tychonoff_of_normal (i726_normal_closed_sub hX isClosed_frontier))
        (homeomorphic_iff_nonempty.2 ⟨e⟩)
    rw [heq]
    exact hWdim _
  exact dim_le_of_countable_closed_cover_of_normal hFn m G ⟨hGcov.1, hGcov.2⟩ hGdim

/-- The closed sets `K i` of the induction step: an order-`(n-1)` closed cover of the union of
the frontiers, inside `U`. -/
private theorem i726_cover_K {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ}
    (U : Fin k → Set X) (hU : IsOpenCover U) (W : Fin k → Set X) (n : ℕ)
    (hWdim : ∀ i, dim ↥(frontier (W i)) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) :
    ∃ K : Fin k → Set X, (∀ i, IsClosed (K i)) ∧ (∀ i, K i ⊆ U i) ∧
      (⋃ i, frontier (W i)) ⊆ ⋃ i, K i ∧ OrderLE K ((n : ℤ) - 1) := by
  have hFc : IsClosed (⋃ i, frontier (W i)) := isClosed_iUnion_of_finite fun i => isClosed_frontier
  by_cases hFe : (⋃ i, frontier (W i)) = ∅
  · exact ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => Set.empty_subset _,
      by rw [hFe]; exact Set.empty_subset _, i726_orderLE_empty _ (by omega)⟩
  rcases Nat.eq_zero_or_pos n with hn | hn
  · exfalso
    apply hFe
    subst hn
    have hd : ∀ i, dim ↥(frontier (W i)) ≤ ((-1 : ℤ) : WithTop ℤ) := fun i => by
      simpa using hWdim i
    exact Set.iUnion_eq_empty.2 fun i =>
      Set.isEmpty_coe_sort.1 (i726_isEmpty_of_dim_le_neg_one (i726_normal_closed_sub hX isClosed_frontier)
        (hd i))
  have hk : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h0 | h0
    · subst h0
      exact absurd (by simp) hFe
    · exact h0
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hdimF : dim ↥(⋃ i, frontier (W i)) ≤ ((m : ℤ) : WithTop ℤ) :=
    i726_dim_le_of_frontier_union hX hk W m (fun i => by simpa using hWdim i)
  obtain ⟨K, hKc, hKU, hFK, hKord⟩ :=
    i726_closed_cover_of_dim hX U hU (⋃ i, frontier (W i)) hFc m hdimF
  refine ⟨K, hKc, hKU, hFK, ?_⟩
  have e : ((m + 1 : ℕ) : ℤ) - 1 = (m : ℤ) := by push_cast; ring
  rw [e]
  exact hKord

/-- Assembling the closed refinement: the closures `cl V i` together with the pieces
`cl W i \ (V ∪ ⋃_{j<i} W j)` form a closed refinement of order at most `n`. -/
private theorem i726_assemble {X : Type u} [TopologicalSpace X] {k n : ℕ} (U V W : Fin k → Set X)
    (hWo : ∀ i, IsOpen (W i)) (hWU : ∀ i, closure (W i) ⊆ U i) (hWcov : ∀ x : X, ∃ i, x ∈ closure (W i))
    (hVo : ∀ i, IsOpen (V i)) (hVU : ∀ i, closure (V i) ⊆ U i)
    (hFV : (⋃ i, frontier (W i)) ⊆ ⋃ j, V j)
    (hord : OrderLE (fun i => closure (V i)) ((n : ℤ) - 1)) :
    ∃ (m : ℕ) (G : Fin m → Set X), IsClosedCover G ∧ IsRefinement G U ∧ OrderLE G (n : ℤ) := by
  classical
  obtain ⟨Fi, hFi⟩ : ∃ Fi : Fin k → Set X, ∀ i, Fi i = closure (W i) \
      ((⋃ j, V j) ∪ ⋃ j, ⋃ (_ : j < i), W j) := ⟨_, fun _ => rfl⟩
  obtain ⟨G, hGl, hGr⟩ : ∃ G : Fin (k + k) → Set X, (∀ i : Fin k, G (Fin.castAdd k i) = closure (V i)) ∧
      (∀ i : Fin k, G (Fin.natAdd k i) = Fi i) :=
    ⟨Fin.append (fun i => closure (V i)) Fi, fun i => Fin.append_left _ _ i,
      fun i => Fin.append_right _ _ i⟩
  have hunion : ∀ i : Fin k, IsOpen (⋃ j, ⋃ (_ : j < i), W j) := fun i =>
    isOpen_iUnion fun j => isOpen_iUnion fun _ => hWo j
  have hVallo : IsOpen (⋃ j, V j) := isOpen_iUnion hVo
  -- the cover
  have hcov : (⋃ j, G j) = univ := by
    refine Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ?_
    by_cases hxV : x ∈ ⋃ j, V j
    · obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hxV
      exact ⟨Fin.castAdd k i, by rw [hGl]; exact subset_closure hi⟩
    · have hSne : (Finset.univ.filter (fun i => x ∈ closure (W i))).Nonempty := by
        obtain ⟨i, hi⟩ := hWcov x
        exact ⟨i, Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩⟩
      have hi0 : x ∈ closure (W ((Finset.univ.filter (fun i => x ∈ closure (W i))).min' hSne)) :=
        (Finset.mem_filter.1 (Finset.min'_mem _ hSne)).2
      have hmin : ∀ j, x ∈ closure (W j) →
          (Finset.univ.filter (fun i => x ∈ closure (W i))).min' hSne ≤ j := fun j hj =>
        Finset.min'_le _ j (Finset.mem_filter.2 ⟨Finset.mem_univ _, hj⟩)
      refine ⟨Fin.natAdd k ((Finset.univ.filter (fun i => x ∈ closure (W i))).min' hSne), ?_⟩
      rw [hGr, hFi]
      refine ⟨hi0, fun hx => ?_⟩
      rcases hx with hxV' | hxU
      · exact hxV hxV'
      · obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxU
        obtain ⟨hjlt, hxj⟩ := Set.mem_iUnion.1 hj
        exact (not_lt.2 (hmin j (subset_closure hxj))) hjlt
  have hclosed : ∀ j, IsClosed (G j) := by
    intro j
    refine Fin.addCases (fun i => ?_) (fun i => ?_) j
    · rw [hGl]; exact isClosed_closure
    · rw [hGr, hFi]; exact isClosed_closure.sdiff (hVallo.union (hunion i))
  -- the pairwise disjointness of the pieces
  have hdisj : ∀ a b : Fin k, a < b → ∀ x, x ∈ Fi a → x ∈ Fi b → False := by
    intro a b hab x hxa hxb
    rw [hFi] at hxa hxb
    have hxWa : x ∉ W a := fun h =>
      hxb.2 (Or.inr (Set.mem_iUnion.2 ⟨a, Set.mem_iUnion.2 ⟨hab, h⟩⟩))
    have hfr : x ∈ frontier (W a) := by
      rw [(hWo a).frontier_eq]
      exact ⟨hxa.1, hxWa⟩
    have hxF : x ∈ ⋃ i, frontier (W i) := Set.mem_iUnion.2 ⟨a, hfr⟩
    exact hxa.2 (Or.inl (hFV hxF))
  have hRcard : ∀ x : X, (Finset.univ.filter (fun i : Fin k => x ∈ Fi i)).card ≤ 1 := by
    intro x
    refine Finset.card_le_one.2 fun a ha b hb => ?_
    have ha' := (Finset.mem_filter.1 ha).2
    have hb' := (Finset.mem_filter.1 hb).2
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hdisj a b h x ha' hb'
    · exact hdisj b a h x hb' ha'
  refine ⟨k + k, G, ⟨hcov, hclosed⟩, ?_, ?_⟩
  · -- refinement
    intro j
    refine Fin.addCases (fun i => ⟨i, ?_⟩) (fun i => ⟨i, ?_⟩) j
    · rw [hGl]; exact hVU i
    · rw [hGr, hFi]; exact fun x hx => hWU i hx.1
  · -- order
    refine i726_orderLE_of_count G (n : ℤ) fun x => ?_
    have e1 : (Finset.univ.filter (fun s : Fin (k + k) => x ∈ G s)).card =
        (Finset.univ.filter (fun i : Fin k => x ∈ closure (V i))).card +
          (Finset.univ.filter (fun i : Fin k => x ∈ Fi i)).card := by
      rw [Finset.card_filter, Finset.card_filter, Finset.card_filter, Fin.sum_univ_add]
      simp only [hGl, hGr]
    have hL := i726_card_le_of_orderLE (fun i => closure (V i)) ((n : ℤ) - 1) (by omega) hord x
    have hR := hRcard x
    omega

/-- Engelking 7.2.6. A criterion for covering dimension in a normal space. Let `X` be normal and `n` a natural
number. Suppose that for every pair of disjoint closed sets `A`, `B` in `X` there is an open set `W` with `A ⊆ W`,
`closure W ⊆ X \ B`, and whose frontier has covering dimension at most `n - 1`. Then `dim X ≤ n`. -/
theorem dim_le_of_separating_open_with_small_frontier {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℕ)
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ W : Set X, IsOpen W ∧ A ⊆ W ∧ closure W ⊆ Bᶜ ∧
        dim ↥(frontier W) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have hT := tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)
  refine (hT.out 1 5).mpr ?_
  intro k U hU
  obtain ⟨A, -, hAsh, hAfc, -⟩ := exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k U hU
  have hAc : ∀ i, IsClosed (A i) := fun i => i726_isClosed_of_fc (hAfc i)
  have hAU : ∀ i, A i ⊆ U i := hAsh.2
  choose W hWo hAW hWcl hWdim using fun i =>
    h (A i) (U i)ᶜ (hAc i) (hU.2 i).isClosed_compl
      (Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (hAU i hx.1))
  have hWU : ∀ i, closure (W i) ⊆ U i := fun i x hx => by
    have := hWcl i hx
    rwa [compl_compl] at this
  have hWcov : ∀ x : X, ∃ i, x ∈ closure (W i) := fun x => by
    have hx : x ∈ ⋃ i, A i := by rw [hAsh.1]; exact Set.mem_univ x
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    exact ⟨i, subset_closure (hAW i hi)⟩
  obtain ⟨K, hKc, hKU, hFK, hKord⟩ := i726_cover_K hX U hU W n hWdim
  obtain ⟨V, hVo, hKV, hVU, hVord⟩ :=
    i726_swell_order hX U K (fun i => hU.2 i) hKc hKU hKord
  exact i726_assemble U V W hWo hWU hWcov hVo hVU (hFK.trans (Set.iUnion_mono hKV)) hVord

end Engelking
