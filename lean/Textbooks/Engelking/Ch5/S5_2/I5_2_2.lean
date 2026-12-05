import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Helper: in a countably paracompact space, every countable open cover `G` (indexed by `ℕ`) has a
locally finite open shrinking `V n ⊆ G n` that still covers the space. -/
private theorem cp_locallyFinite_shrink {X : Type u} [TopologicalSpace X]
    (hcp : IsCountablyParacompact X) (G : ℕ → Set X) (hGo : ∀ n, IsOpen (G n))
    (hGc : ⋃ n, G n = univ) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, V n ⊆ G n) ∧ (⋃ n, V n = univ) ∧
      ∀ x, {n | x ∈ V n}.Finite := by
  have hcovA : (⋃ k : ULift.{u} ℕ, G k.down) = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ n, G n := by rw [hGc]; exact mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨ULift.up n, hn⟩
  have hA : IsOpenCover (fun k : ULift.{u} ℕ => G k.down) :=
    ⟨hcovA, fun k => hGo k.down⟩
  obtain ⟨T, B, hBcov, hBref, hBlf⟩ :=
    hcp.2 (ULift.{u} ℕ) inferInstance (fun k : ULift.{u} ℕ => G k.down) hA
  have hBU : ⋃ t, B t = univ := hBcov.1
  have hBo : ∀ t, IsOpen (B t) := hBcov.2
  have hk' : ∀ t, ∃ s : ULift.{u} ℕ, B t ⊆ G s.down := hBref
  choose k hk using hk'
  refine ⟨fun n => ⋃ (t : T) (_ : (k t).down = n), B t,
    fun n => isOpen_iUnion fun t => isOpen_iUnion fun _ => hBo t, ?_, ?_, ?_⟩
  · intro n
    dsimp only
    refine iUnion_subset fun t => iUnion_subset fun (h : (k t).down = n) => ?_
    rw [← h]
    exact hk t
  · dsimp only
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ t, B t := by rw [hBU]; exact mem_univ x
    obtain ⟨t, ht⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨(k t).down, mem_iUnion.2 ⟨t, mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
  · intro x
    obtain ⟨U, hU, hfin⟩ := hBlf x
    refine (hfin.image (fun t => (k t).down)).subset ?_
    intro n hn
    have hn' : x ∈ ⋃ t, ⋃ (_ : (k t).down = n), B t := hn
    obtain ⟨t, ht⟩ := mem_iUnion.1 hn'
    obtain ⟨hkt, hxt⟩ := mem_iUnion.1 ht
    exact ⟨t, ⟨x, hU.2, hxt⟩, hkt⟩

/-- Helper (Dowker's trick): if every decreasing sequence of closed sets with empty intersection can be
enclosed in open sets with empty intersection, then every countable open cover `U` of a normal space has a
locally finite open shrinking `V n ⊆ U n` covering the space. -/
private theorem exists_locallyFinite_open_refinement {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (H : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n) = ∅ →
        ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ (∀ n, F n ⊆ W n) ∧ (⋂ n, W n) = ∅)
    (U : ℕ → Set X) (hUo : ∀ n, IsOpen (U n)) (hUc : ⋃ n, U n = univ) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, V n ⊆ U n) ∧ (⋃ n, V n = univ) ∧
      ∀ x, ∃ N : Set X, IsOpen N ∧ x ∈ N ∧ {n | (N ∩ V n).Nonempty}.Finite := by
  classical
  -- W i = U 0 ∪ ... ∪ U i, an increasing open sequence
  obtain ⟨W, hWdef⟩ : ∃ W : ℕ → Set X, ∀ i, W i = ⋃ (j : ℕ) (_ : j ≤ i), U j := ⟨_, fun i => rfl⟩
  have hWo : ∀ i, IsOpen (W i) := fun i => by
    rw [hWdef]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hUo j
  have hWmono : ∀ i j, i ≤ j → W i ⊆ W j := fun i j hij => by
    rw [hWdef, hWdef]
    exact iUnion_subset fun k => iUnion_subset fun hk =>
      subset_iUnion_of_subset k (subset_iUnion_of_subset (hk.trans hij) subset_rfl)
  have hWcov : ∀ x, ∃ i, x ∈ W i := fun x => by
    have hx : x ∈ ⋃ n, U n := by rw [hUc]; exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    refine ⟨j, ?_⟩
    rw [hWdef]
    exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨le_rfl, hj⟩⟩
  -- closed decreasing sequence (W i)ᶜ with empty intersection, enclosed by H
  obtain ⟨Z, hZo, hFZ, hZe⟩ := H (fun i => (W i)ᶜ) (fun i => (hWo i).isClosed_compl)
    (fun n => compl_subset_compl.2 (hWmono n (n + 1) (Nat.le_succ n)))
    (by
      apply Set.eq_empty_iff_forall_notMem.2
      intro x hx
      obtain ⟨i, hi⟩ := hWcov x
      exact (mem_iInter.1 hx i) hi)
  -- shrink with closures: open Y i ⊇ (W i)ᶜ with closure (Y i) ⊆ Z i
  have hY : ∀ i, ∃ Y : Set X, IsOpen Y ∧ (W i)ᶜ ⊆ Y ∧ closure Y ⊆ Z i := fun i =>
    normal_exists_closure_subset (hWo i).isClosed_compl (hZo i) (hFZ i)
  choose Y hYo hYsup hYcl using hY
  have hcl : ∀ x, ∃ m, x ∉ closure (Y m) := fun x => by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    have hx : x ∈ ⋂ n, Z n := mem_iInter.2 fun m => hYcl m (hcon m)
    rw [hZe] at hx
    simp at hx
  -- V i = U i ∖ (F 0 ∪ ... ∪ F (i-1)), with F j = (Y j)ᶜ
  obtain ⟨V, hVdef⟩ : ∃ V : ℕ → Set X, ∀ i, V i = U i ∩ ⋂ j ∈ Finset.range i, Y j :=
    ⟨_, fun i => rfl⟩
  have hVo : ∀ i, IsOpen (V i) := fun i => by
    rw [hVdef]
    exact (hUo i).inter (isOpen_biInter_finset fun j _ => hYo j)
  have hVU : ∀ i, V i ⊆ U i := fun i => by
    rw [hVdef]
    exact inter_subset_left
  have hVY : ∀ m n, m < n → V n ⊆ Y m := fun m n hmn x hx => by
    rw [hVdef] at hx
    exact mem_iInter₂.1 hx.2 m (Finset.mem_range.2 hmn)
  have hVcov : ⋃ n, V n = univ := by
    apply eq_univ_of_forall
    intro x
    have hex : ∃ i, x ∈ U i := by
      have hx : x ∈ ⋃ n, U n := by rw [hUc]; exact mem_univ x
      exact mem_iUnion.1 hx
    refine mem_iUnion.2 ⟨Nat.find hex, ?_⟩
    rw [hVdef]
    refine ⟨Nat.find_spec hex, mem_iInter₂.2 fun j hj => ?_⟩
    have hjlt : j < Nat.find hex := Finset.mem_range.1 hj
    apply hYsup j
    rw [Set.mem_compl_iff]
    intro hw
    rw [hWdef] at hw
    obtain ⟨k, hk⟩ := mem_iUnion.1 hw
    obtain ⟨hkj, hxk⟩ := mem_iUnion.1 hk
    exact Nat.find_min hex (lt_of_le_of_lt hkj hjlt) hxk
  refine ⟨V, hVo, hVU, hVcov, ?_⟩
  intro x
  obtain ⟨m, hm⟩ := hcl x
  refine ⟨(closure (Y m))ᶜ, isClosed_closure.isOpen_compl, hm, ?_⟩
  refine (Set.finite_Iic m).subset ?_
  rintro n ⟨y, hyN, hyV⟩
  rw [Set.mem_Iic]
  by_contra hnm
  rw [Set.mem_compl_iff] at hyN
  exact hyN (subset_closure (hVY m n (not_le.1 hnm) hyV))

/-- Engelking 5.2.2. A normal space is countably paracompact if and only if every decreasing sequence of
closed sets with empty intersection can be enclosed in a sequence of open sets with empty intersection.
The sequence is indexed from `0` (the book indexes from `1`), and inclusion `⊆` is the book's `⊂`. -/
theorem isCountablyParacompact_iff_of_closed_decreasing_sequence {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    IsCountablyParacompact X ↔
      ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n) = ∅ →
        ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ (∀ n, F n ⊆ W n) ∧ (⋂ n, W n) = ∅ := by
  obtain ⟨hT1, hN⟩ := isNormalSpace_iff.1 hX
  constructor
  · intro hcp F hFc hFd hF
    have hAnt : Antitone F := antitone_nat_of_succ_le hFd
    have hGc : ⋃ n, (F n)ᶜ = univ := by
      apply eq_univ_of_forall
      intro x
      have hxF : x ∉ ⋂ n, F n := by rw [hF]; simp
      simp only [mem_iInter, not_forall] at hxF
      obtain ⟨n, hn⟩ := hxF
      exact mem_iUnion.2 ⟨n, hn⟩
    obtain ⟨V, hVo, hVG, hVcov, hVfin⟩ :=
      cp_locallyFinite_shrink hcp (fun n => (F n)ᶜ) (fun n => (hFc n).isOpen_compl) hGc
    refine ⟨fun n => ⋃ (j : ℕ) (_ : n < j), V j,
      fun n => isOpen_iUnion fun j => isOpen_iUnion fun _ => hVo j, ?_, ?_⟩
    · intro n x hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (show x ∈ ⋃ j, V j by rw [hVcov]; exact mem_univ x)
      have hnj : n < j := by
        by_contra hle
        exact hVG j hj (hAnt (not_lt.1 hle) hx)
      exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hnj, hj⟩⟩
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨M, hM⟩ := (hVfin x).bddAbove
      have hxM : x ∈ ⋃ (j : ℕ) (_ : M < j), V j := mem_iInter.1 hx M
      obtain ⟨j, hj⟩ := mem_iUnion.1 hxM
      obtain ⟨hMj, hxj⟩ := mem_iUnion.1 hj
      have hjM : j ≤ M := hM (show j ∈ {n | x ∈ V n} from hxj)
      omega
  · intro H
    have : T1Space X := hT1
    have : NormalSpace X := hN
    refine ⟨inferInstance, fun S hS A hA => ?_⟩
    have hcov : ⋃ s, A s = univ := hA.1
    rcases isEmpty_or_nonempty S with hSe | hSne
    · have hXe : ∀ x : X, False := fun x => by
        have hx : x ∈ ⋃ s, A s := by rw [hcov]; exact mem_univ x
        obtain ⟨s, _⟩ := mem_iUnion.1 hx
        exact isEmptyElim s
      exact ⟨S, A, hA, fun t => ⟨t, subset_rfl⟩, fun x => (hXe x).elim⟩
    · obtain ⟨f, hf⟩ := exists_surjective_nat S
      have hUc : ⋃ n, A (f n) = univ := by
        apply eq_univ_of_forall
        intro x
        have hx : x ∈ ⋃ s, A s := by rw [hcov]; exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        obtain ⟨n, rfl⟩ := hf s
        exact mem_iUnion.2 ⟨n, hs⟩
      obtain ⟨V, hVo, hVU, hVcov, hVfin⟩ :=
        exists_locallyFinite_open_refinement H (fun n => A (f n)) (fun n => hA.2 (f n)) hUc
      refine ⟨ULift.{u} ℕ, fun k => V k.down, ⟨?_, fun k => hVo k.down⟩,
        fun k => ⟨f k.down, hVU k.down⟩, ?_⟩
      · show ⋃ k : ULift.{u} ℕ, V k.down = univ
        apply eq_univ_of_forall
        intro x
        have hx : x ∈ ⋃ n, V n := by rw [hVcov]; exact mem_univ x
        obtain ⟨n, hn⟩ := mem_iUnion.1 hx
        exact mem_iUnion.2 ⟨ULift.up n, hn⟩
      · intro x
        obtain ⟨N, hNo, hxN, hfin⟩ := hVfin x
        refine ⟨N, ⟨hNo, hxN⟩, ?_⟩
        exact Set.Finite.preimage (fun _ _ _ _ h => ULift.down_injective h) hfin

end Engelking
